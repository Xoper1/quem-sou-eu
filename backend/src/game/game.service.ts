import { Injectable } from '@nestjs/common';
import { v4 as uuidv4 } from 'uuid';

export interface Player {
  id: string;
  name: string;
  socketId: string;
  character?: string;
  isHost: boolean;
  score: number;
}

export interface Room {
  id: string;
  name: string;
  hostId: string;
  players: Player[];
  currentTurn?: string;
  status: 'waiting' | 'playing' | 'finished';
  characters: string[];
  usedCharacters: string[];
}

@Injectable()
export class GameService {
  private rooms: Map<string, Room> = new Map();
  private defaultCharacters = [
    'Batman', 'Superman', 'Harry Potter', 'Hermione Granger', 'Darth Vader',
    'Luke Skywalker', 'Sherlock Holmes', 'Wolverine', 'Iron Man', 'Spider-Man',
    'Elsa', 'Mickey Mouse', 'Pikachu', 'Mario', 'Donkey Kong',
    'Coringa', 'Vingador', 'Pirata', 'Ninja', 'Cavaleiro',
    'Fada', 'Bruxa', 'Robô', 'Alien', 'Zombie',
    'Cachorro', 'Gato', 'Leão', 'Tigre', 'Elefante',
    'Flamengo', 'Palmeiras', 'São Paulo', 'Corinthians', 'Brasil',
    'Lula', 'Bolsonaro', 'Pelé', 'Neymar', 'Messi',
    'iPhone', 'Computador', 'Carro', 'Avião', 'Barco',
    'Pizza', 'Hambúrguer', 'Sorvete', 'Bolo', 'Chocolate'
  ];

  createRoom(hostId: string, hostName: string, roomName: string, socketId: string): Room {
    const roomId = uuidv4();
    const host: Player = {
      id: hostId,
      name: hostName,
      socketId,
      isHost: true,
      score: 0,
    };

    const room: Room = {
      id: roomId,
      name: roomName,
      hostId,
      players: [host],
      status: 'waiting',
      characters: [...this.defaultCharacters],
      usedCharacters: [],
    };

    this.rooms.set(roomId, room);
    return room;
  }

  joinRoom(roomId: string, playerId: string, playerName: string, socketId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room || room.status !== 'waiting') {
      return null;
    }

    const player: Player = {
      id: playerId,
      name: playerName,
      socketId,
      isHost: false,
      score: 0,
    };

    room.players.push(player);
    return room;
  }

  leaveRoom(roomId: string, playerId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room) return null;

    room.players = room.players.filter(p => p.id !== playerId);

    if (room.players.length === 0) {
      this.rooms.delete(roomId);
      return null;
    }

    // Se o host saiu, transfere para o primeiro jogador
    if (room.hostId === playerId && room.players.length > 0) {
      room.hostId = room.players[0].id;
      room.players[0].isHost = true;
    }

    return room;
  }

  startGame(roomId: string, hostId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room || room.hostId !== hostId || room.players.length < 2) {
      return null;
    }

    // Distribui personagens aleatórios
    const availableCharacters = room.characters.filter(
      char => !room.usedCharacters.includes(char)
    );

    if (availableCharacters.length < room.players.length) {
      // Reset personagens usados se necessário
      room.usedCharacters = [];
    }

    room.players.forEach(player => {
      const randomIndex = Math.floor(Math.random() * room.characters.length);
      player.character = room.characters[randomIndex];
      room.usedCharacters.push(player.character);
    });

    room.status = 'playing';
    room.currentTurn = room.players[0].id;
    return room;
  }

  getRoom(roomId: string): Room | undefined {
    return this.rooms.get(roomId);
  }

  updatePlayerSocket(roomId: string, playerId: string, socketId: string): void {
    const room = this.rooms.get(roomId);
    if (!room) return;

    const player = room.players.find(p => p.id === playerId);
    if (player) {
      player.socketId = socketId;
    }
  }

  nextTurn(roomId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room || room.status !== 'playing') return null;

    const currentIndex = room.players.findIndex(p => p.id === room.currentTurn);
    const nextIndex = (currentIndex + 1) % room.players.length;
    room.currentTurn = room.players[nextIndex].id;

    return room;
  }

  makeGuess(roomId: string, playerId: string, guess: string): { success: boolean; room: Room | null } {
    const room = this.rooms.get(roomId);
    if (!room || room.status !== 'playing') {
      return { success: false, room: null };
    }

    const player = room.players.find(p => p.id === playerId);
    if (!player || !player.character) {
      return { success: false, room };
    }

    const success = player.character.toLowerCase() === guess.toLowerCase();
    if (success) {
      player.score += 1;
      // Remove o personagem usado e atribui um novo
      const availableCharacters = room.characters.filter(
        char => !room.usedCharacters.includes(char)
      );
      if (availableCharacters.length > 0) {
        const randomIndex = Math.floor(Math.random() * availableCharacters.length);
        player.character = availableCharacters[randomIndex];
        room.usedCharacters.push(player.character);
      }
      // Próximo turno
      this.nextTurn(roomId);
    }

    return { success, room };
  }

  endGame(roomId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room) return null;

    room.status = 'finished';
    return room;
  }

  resetGame(roomId: string, hostId: string): Room | null {
    const room = this.rooms.get(roomId);
    if (!room || room.hostId !== hostId) return null;

    room.players.forEach(player => {
      player.character = undefined;
    });
    room.usedCharacters = [];
    room.status = 'waiting';
    room.currentTurn = undefined;

    return room;
  }

  getRoomByPlayerSocket(socketId: string): Room | null {
    for (const room of this.rooms.values()) {
      if (room.players.some(p => p.socketId === socketId)) {
        return room;
      }
    }
    return null;
  }
}