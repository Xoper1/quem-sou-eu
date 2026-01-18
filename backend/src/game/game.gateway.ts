import {
  WebSocketGateway,
  WebSocketServer,
  SubscribeMessage,
  OnGatewayConnection,
  OnGatewayDisconnect,
  MessageBody,
  ConnectedSocket,
} from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';
import { GameService, Room, Player } from './game.service';
import { v4 as uuidv4 } from 'uuid';

@WebSocketGateway({
  cors: {
    origin: '*',
    credentials: true,
  },
})
export class GameGateway implements OnGatewayConnection, OnGatewayDisconnect {
  @WebSocketServer()
  server: Server;

  constructor(private readonly gameService: GameService) {}

  handleConnection(client: Socket) {
    console.log(`Cliente conectado: ${client.id}`);
  }

  handleDisconnect(client: Socket) {
    console.log(`Cliente desconectado: ${client.id}`);
    const room = this.gameService.getRoomByPlayerSocket(client.id);
    if (room) {
      const player = room.players.find(p => p.socketId === client.id);
      if (player) {
        const updatedRoom = this.gameService.leaveRoom(room.id, player.id);
        if (updatedRoom) {
          this.server.to(room.id).emit('roomUpdated', updatedRoom);
        } else {
          this.server.to(room.id).emit('roomClosed');
        }
      }
    }
  }

  @SubscribeMessage('createRoom')
  handleCreateRoom(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { playerName: string; roomName: string },
  ) {
    const playerId = uuidv4();
    const room = this.gameService.createRoom(
      playerId,
      data.playerName,
      data.roomName,
      client.id,
    );

    client.join(room.id);
    client.emit('roomCreated', {
      room,
      playerId,
    });

    return { room, playerId };
  }

  @SubscribeMessage('joinRoom')
  handleJoinRoom(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string; playerName: string },
  ) {
    const playerId = uuidv4();
    const room = this.gameService.joinRoom(
      data.roomId,
      playerId,
      data.playerName,
      client.id,
    );

    if (!room) {
      client.emit('joinError', { message: 'Sala não encontrada ou já iniciada' });
      return { error: 'Sala não encontrada' };
    }

    client.join(room.id);
    this.server.to(room.id).emit('roomUpdated', room);
    client.emit('joinedRoom', { room, playerId });

    return { room, playerId };
  }

  @SubscribeMessage('startGame')
  handleStartGame(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string; playerId: string },
  ) {
    const room = this.gameService.startGame(data.roomId, data.playerId);

    if (!room) {
      client.emit('startError', { message: 'Não foi possível iniciar o jogo' });
      return { error: 'Erro ao iniciar jogo' };
    }

    // Envia o personagem de cada jogador apenas para ele
    room.players.forEach(player => {
      const playerSocket = this.server.sockets.sockets.get(player.socketId);
      if (playerSocket) {
        playerSocket.emit('gameStarted', {
          character: player.character,
          room,
        });
      }
    });

    this.server.to(room.id).emit('roomUpdated', room);
    return { room };
  }

  @SubscribeMessage('makeGuess')
  handleMakeGuess(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string; playerId: string; guess: string },
  ) {
    const result = this.gameService.makeGuess(data.roomId, data.playerId, data.guess);

    if (!result.room) {
      client.emit('guessError', { message: 'Erro ao processar palpite' });
      return { error: 'Erro ao processar palpite' };
    }

    const player = result.room.players.find(p => p.id === data.playerId);
    
    if (result.success) {
      // Notifica todos sobre o acerto
      this.server.to(result.room.id).emit('guessResult', {
        playerName: player?.name,
        guess: data.guess,
        success: true,
        room: result.room,
      });

      // Envia novo personagem para o jogador
      if (player) {
        const playerSocket = this.server.sockets.sockets.get(player.socketId);
        if (playerSocket) {
          playerSocket.emit('newCharacter', {
            character: player.character,
          });
        }
      }
    } else {
      // Notifica apenas o jogador sobre o erro
      client.emit('guessResult', {
        success: false,
        message: 'Palpite incorreto!',
      });
    }

    this.server.to(result.room.id).emit('roomUpdated', result.room);
    return result;
  }

  @SubscribeMessage('nextTurn')
  handleNextTurn(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string },
  ) {
    const room = this.gameService.nextTurn(data.roomId);

    if (!room) {
      return { error: 'Erro ao passar turno' };
    }

    this.server.to(room.id).emit('roomUpdated', room);
    return { room };
  }

  @SubscribeMessage('getRoom')
  handleGetRoom(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string },
  ) {
    const room = this.gameService.getRoom(data.roomId);
    
    if (!room) {
      client.emit('roomNotFound');
      return { error: 'Sala não encontrada' };
    }

    client.emit('roomInfo', room);
    return { room };
  }

  @SubscribeMessage('endGame')
  handleEndGame(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string },
  ) {
    const room = this.gameService.endGame(data.roomId);

    if (!room) {
      return { error: 'Erro ao finalizar jogo' };
    }

    this.server.to(room.id).emit('gameEnded', room);
    this.server.to(room.id).emit('roomUpdated', room);
    return { room };
  }

  @SubscribeMessage('resetGame')
  handleResetGame(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string; playerId: string },
  ) {
    const room = this.gameService.resetGame(data.roomId, data.playerId);

    if (!room) {
      client.emit('resetError', { message: 'Apenas o host pode resetar o jogo' });
      return { error: 'Erro ao resetar jogo' };
    }

    this.server.to(room.id).emit('gameReset', room);
    this.server.to(room.id).emit('roomUpdated', room);
    return { room };
  }

  @SubscribeMessage('sendMessage')
  handleSendMessage(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { roomId: string; playerId: string; message: string },
  ) {
    const room = this.gameService.getRoom(data.roomId);
    if (!room) return { error: 'Sala não encontrada' };

    const player = room.players.find(p => p.id === data.playerId);
    if (!player) return { error: 'Jogador não encontrado' };

    this.server.to(room.id).emit('messageReceived', {
      playerName: player.name,
      message: data.message,
      timestamp: new Date().toISOString(),
    });

    return { success: true };
  }
}