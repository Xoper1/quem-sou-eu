# 🎮 Quem Sou Eu?

Jogo multiplayer "Quem Sou Eu?" desenvolvido com NestJS (backend) e Flutter (frontend).

## 📋 Sobre o Jogo

"Quem Sou Eu?" é um jogo de adivinhação onde cada jogador recebe um personagem/filme/objeto e precisa adivinhar quem ou o que é fazendo perguntas de sim/não ou palpites diretos.

## 🏗️ Arquitetura

- **Backend**: NestJS com WebSocket para comunicação em tempo real
- **Frontend**: Flutter (Dart) para aplicação multiplataforma

## 🚀 Como Executar

### Backend

**Windows PowerShell:**
```powershell
cd backend
npm install
npm run start:dev
```

**Linux/Mac/Bash:**
```bash
cd backend && npm install && npm run start:dev
```

O servidor estará rodando em `http://localhost:3000`

### Frontend

**Windows PowerShell:**
```powershell
cd frontend
flutter pub get
flutter run
```

**Linux/Mac/Bash:**
```bash
cd frontend && flutter pub get && flutter run
```

## 📁 Estrutura do Projeto

```
Party-Jogos/
├── backend/          # API NestJS
│   ├── src/
│   │   ├── game/    # Lógica do jogo
│   │   └── ...
│   └── package.json
│
└── frontend/         # App Flutter
    ├── lib/
    │   ├── screens/ # Telas da aplicação
    │   ├── services/ # Serviços WebSocket
    │   └── main.dart
    └── pubspec.yaml
```

## 🎯 Funcionalidades

- ✅ Criação de salas de jogo
- ✅ Entrada em salas existentes via ID
- ✅ Sistema de host/jogadores
- ✅ Distribuição aleatória de personagens
- ✅ Sistema de turnos
- ✅ Palpites em tempo real
- ✅ Sistema de pontuação
- ✅ Chat em tempo real
- ✅ Interface moderna e responsiva

## 📝 Como Jogar

1. **Criar uma Sala**: O host cria uma sala e recebe um ID único
2. **Entrar na Sala**: Outros jogadores entram usando o ID da sala
3. **Iniciar o Jogo**: O host inicia o jogo quando houver pelo menos 2 jogadores
4. **Adivinhar**: Cada jogador vê seu personagem na testa e tenta adivinhar
5. **Fazer Palpites**: Durante seu turno, o jogador pode fazer um palpite
6. **Pontuação**: Ao acertar, ganha pontos e recebe um novo personagem

## ☁️ Deploy na Nuvem

Para fazer deploy do backend na nuvem e acessar de qualquer lugar:

📖 Veja os guias:
- `DEPLOY_GUIA_RAPIDO.md` - Guia rápido de deploy
- `GUIA_DEPLOY_VERCEL.md` - Guia completo de deploy (Vercel, Railway, Render)
- `GUIA_ACESSO_REMOTO.md` - Guia de acesso remoto

## 🛠️ Tecnologias

### Backend
- NestJS 10
- Socket.IO
- TypeScript
- UUID

### Frontend
- Flutter 3.0+
- socket_io_client
- Material Design 3

## 📄 Licença

MIT