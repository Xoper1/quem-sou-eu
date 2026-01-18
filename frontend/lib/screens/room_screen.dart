import 'package:flutter/material.dart';
import '../services/game_service.dart';

class RoomScreen extends StatefulWidget {
  final Map<String, dynamic> room;
  final String playerId;
  final GameService gameService;

  const RoomScreen({
    super.key,
    required this.room,
    required this.playerId,
    required this.gameService,
  });

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  late Map<String, dynamic> _room;
  String? _character;
  final TextEditingController _guessController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];

  bool get _isHost => _room['hostId'] == widget.playerId;
  bool get _isMyTurn => _room['currentTurn'] == widget.playerId;
  bool get _isPlaying => _room['status'] == 'playing';

  @override
  void initState() {
    super.initState();
    _room = widget.room;
    
    widget.gameService.onRoomUpdated = (data) {
      if (mounted) {
        setState(() {
          _room = data;
        });
      }
    };

    widget.gameService.onGameStarted = (data) {
      if (mounted) {
        setState(() {
          _character = data['character'];
          _room = data['room'];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Jogo iniciado!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    };

    widget.gameService.onNewCharacter = (data) {
      if (mounted) {
        setState(() {
          _character = data['character'];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Parabéns! Novo personagem atribuído.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    };

    widget.gameService.onGuessResult = (data) {
      if (data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${data['playerName']} acertou: ${data['guess']}'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Palpite incorreto!'),
            backgroundColor: Colors.red,
          ),
        );
      }
      if (mounted && data['room'] != null) {
        setState(() {
          _room = data['room'];
        });
      }
    };

    widget.gameService.onGameEnded = (data) {
      if (mounted) {
        setState(() {
          _room = data;
        });
        _showGameEndDialog();
      }
    };

    widget.gameService.onGameReset = (data) {
      if (mounted) {
        setState(() {
          _room = data;
          _character = null;
        });
      }
    };

    widget.gameService.onMessageReceived = (data) {
      if (mounted) {
        setState(() {
          _messages.add(data);
        });
      }
    };

    widget.gameService.onRoomClosed = () {
      if (mounted) {
        Navigator.popUntil(context, (route) => route.isFirst);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('A sala foi fechada')),
        );
      }
    };

    widget.gameService.onError = (message) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    };
  }

  void _showGameEndDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Jogo Finalizado!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Pontuação Final:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...(_room['players'] as List).map<Widget>((player) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(player['name']),
                  Text('${player['score']} pontos'),
                ],
              ),
            )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _startGame() {
    widget.gameService.startGame(_room['id'], widget.playerId);
  }

  void _makeGuess() {
    if (_guessController.text.trim().isEmpty) return;
    
    widget.gameService.makeGuess(
      _room['id'],
      widget.playerId,
      _guessController.text.trim(),
    );
    _guessController.clear();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    
    widget.gameService.sendMessage(
      _room['id'],
      widget.playerId,
      _messageController.text.trim(),
    );
    _messageController.clear();
  }

  void _resetGame() {
    widget.gameService.resetGame(_room['id'], widget.playerId);
  }

  @override
  Widget build(BuildContext context) {
    final players = _room['players'] as List;

    return Scaffold(
      appBar: AppBar(
        title: Text('Sala: ${_room['name']}'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        actions: [
          if (_isHost && _isPlaying)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetGame,
              tooltip: 'Resetar Jogo',
            ),
        ],
      ),
      body: Column(
        children: [
          // Info da Sala
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Column(
              children: [
                Text(
                  'ID da Sala: ${_room['id']}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Status: ${_room['status'] == 'waiting' ? 'Aguardando' : _room['status'] == 'playing' ? 'Jogando' : 'Finalizado'}'),
                if (_isPlaying)
                  Text(
                    'Turno: ${_isMyTurn ? 'SEU TURNO' : players.firstWhere((p) => p['id'] == _room['currentTurn'])['name']}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _isMyTurn ? Colors.green : Colors.orange,
                    ),
                  ),
              ],
            ),
          ),

          // Personagem (se estiver jogando)
          if (_isPlaying && _character != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.purple.shade300, width: 2),
              ),
              child: Column(
                children: [
                  const Text(
                    'QUEM VOCÊ É?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _character!,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
            ),

          // Jogadores
          Expanded(
            flex: 2,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: players.length,
              itemBuilder: (context, index) {
                final player = players[index];
                final isMe = player['id'] == widget.playerId;
                final isCurrentTurn = _isPlaying && player['id'] == _room['currentTurn'];

                return Card(
                  color: isMe ? Colors.blue.shade50 : null,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isCurrentTurn ? Colors.green : Colors.blue,
                      child: Text(
                        player['name'][0].toUpperCase(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      player['name'],
                      style: TextStyle(
                        fontWeight: isMe ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text('${player['score']} pontos'),
                    trailing: player['isHost']
                        ? const Icon(Icons.star, color: Colors.amber)
                        : null,
                  ),
                );
              },
            ),
          ),

          // Chat
          Expanded(
            flex: 1,
            child: Column(
              children: [
                const Divider(),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Chat', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          '${message['playerName']}: ${message['message']}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: const InputDecoration(
                            hintText: 'Digite uma mensagem...',
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.all(8),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: _sendMessage,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Ações
          if (!_isPlaying && _isHost)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: players.length < 2 ? null : _startGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Iniciar Jogo',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),

          if (_isPlaying && _isMyTurn)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _guessController,
                      decoration: const InputDecoration(
                        labelText: 'Seu palpite',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onSubmitted: (_) => _makeGuess(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _makeGuess,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Tentar'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _guessController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}