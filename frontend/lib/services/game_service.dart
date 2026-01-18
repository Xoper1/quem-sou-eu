import 'package:socket_io_client/socket_io_client.dart' as IO;

class GameService {
  IO.Socket? socket;
  Function(Map<String, dynamic>)? onRoomCreated;
  Function(Map<String, dynamic>)? onJoinedRoom;
  Function(Map<String, dynamic>)? onRoomUpdated;
  Function(Map<String, dynamic>)? onGameStarted;
  Function(Map<String, dynamic>)? onNewCharacter;
  Function(Map<String, dynamic>)? onGuessResult;
  Function(Map<String, dynamic>)? onGameEnded;
  Function(Map<String, dynamic>)? onGameReset;
  Function(Map<String, dynamic>)? onMessageReceived;
  Function()? onRoomClosed;
  Function(String)? onError;

  void connect(String serverUrl) {
    socket = IO.io(serverUrl, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket!.connect();

    socket!.onConnect((_) {
      print('Conectado ao servidor');
    });

    socket!.onDisconnect((_) {
      print('Desconectado do servidor');
    });

    socket!.on('roomCreated', (data) {
      onRoomCreated?.call(data);
    });

    socket!.on('joinedRoom', (data) {
      onJoinedRoom?.call(data);
    });

    socket!.on('roomUpdated', (data) {
      onRoomUpdated?.call(data);
    });

    socket!.on('gameStarted', (data) {
      onGameStarted?.call(data);
    });

    socket!.on('newCharacter', (data) {
      onNewCharacter?.call(data);
    });

    socket!.on('guessResult', (data) {
      onGuessResult?.call(data);
    });

    socket!.on('gameEnded', (data) {
      onGameEnded?.call(data);
    });

    socket!.on('gameReset', (data) {
      onGameReset?.call(data);
    });

    socket!.on('messageReceived', (data) {
      onMessageReceived?.call(data);
    });

    socket!.on('roomClosed', (_) {
      onRoomClosed?.call();
    });

    socket!.on('joinError', (data) {
      onError?.call(data['message'] ?? 'Erro ao entrar na sala');
    });

    socket!.on('startError', (data) {
      onError?.call(data['message'] ?? 'Erro ao iniciar o jogo');
    });

    socket!.on('guessError', (data) {
      onError?.call(data['message'] ?? 'Erro ao processar palpite');
    });

    socket!.on('resetError', (data) {
      onError?.call(data['message'] ?? 'Erro ao resetar o jogo');
    });

    socket!.on('roomNotFound', (_) {
      onError?.call('Sala não encontrada');
    });
  }

  void createRoom(String playerName, String roomName) {
    socket?.emit('createRoom', {
      'playerName': playerName,
      'roomName': roomName,
    });
  }

  void joinRoom(String roomId, String playerName) {
    socket?.emit('joinRoom', {
      'roomId': roomId,
      'playerName': playerName,
    });
  }

  void startGame(String roomId, String playerId) {
    socket?.emit('startGame', {
      'roomId': roomId,
      'playerId': playerId,
    });
  }

  void makeGuess(String roomId, String playerId, String guess) {
    socket?.emit('makeGuess', {
      'roomId': roomId,
      'playerId': playerId,
      'guess': guess,
    });
  }

  void nextTurn(String roomId) {
    socket?.emit('nextTurn', {
      'roomId': roomId,
    });
  }

  void getRoom(String roomId) {
    socket?.emit('getRoom', {
      'roomId': roomId,
    });
  }

  void endGame(String roomId) {
    socket?.emit('endGame', {
      'roomId': roomId,
    });
  }

  void resetGame(String roomId, String playerId) {
    socket?.emit('resetGame', {
      'roomId': roomId,
      'playerId': playerId,
    });
  }

  void sendMessage(String roomId, String playerId, String message) {
    socket?.emit('sendMessage', {
      'roomId': roomId,
      'playerId': playerId,
      'message': message,
    });
  }

  void disconnect() {
    socket?.disconnect();
    socket?.dispose();
  }
}