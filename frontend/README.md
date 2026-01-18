# Quem Sou Eu? - Frontend

Frontend do jogo "Quem Sou Eu?" desenvolvido em Flutter.

## Pré-requisitos

- Flutter SDK (versão 3.0.0 ou superior)
- Dart SDK

## Instalação

```bash
flutter pub get
```

## Execução

```bash
flutter run
```

## Funcionalidades

- Criação de salas de jogo
- Entrada em salas existentes
- Interface de jogo em tempo real
- Sistema de turnos
- Chat em tempo real
- Sistema de pontuação
- Visualização de personagens

## Estrutura

- `lib/main.dart`: Ponto de entrada da aplicação
- `lib/screens/`: Telas da aplicação
  - `home_screen.dart`: Tela inicial
  - `create_room_screen.dart`: Tela de criação de sala
  - `join_room_screen.dart`: Tela de entrada em sala
  - `room_screen.dart`: Tela principal do jogo
- `lib/services/`: Serviços
  - `game_service.dart`: Serviço de comunicação WebSocket

## Configuração

Certifique-se de que o backend está rodando em `http://localhost:3000` ou atualize a URL no código:

- `lib/screens/create_room_screen.dart`
- `lib/screens/join_room_screen.dart`