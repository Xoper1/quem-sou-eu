# 🚀 Guia de Configuração Rápida

## Pré-requisitos

### Backend
- Node.js 18+ e npm
- TypeScript

### Frontend
- Flutter SDK 3.0+
- Dart SDK

## Passo a Passo

### 1. Configurar o Backend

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

O servidor iniciará em `http://localhost:3000`

### 2. Configurar o Frontend

Em um novo terminal:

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

### 3. Testar o Jogo

1. Abra o app Flutter
2. Crie uma sala como host
3. Anote o ID da sala
4. Em outro dispositivo/emulador, entre na sala usando o ID
5. O host clica em "Iniciar Jogo"
6. Divirta-se!

## Nota sobre IP Local

Se estiver testando em dispositivos físicos ou emuladores diferentes, você precisará alterar o endereço do servidor nos arquivos:

- `frontend/lib/screens/create_room_screen.dart`
- `frontend/lib/screens/join_room_screen.dart`

Altere `http://localhost:3000` para `http://SEU_IP_LOCAL:3000`

Para descobrir seu IP local:
- **Windows**: `ipconfig` no PowerShell
- **Mac/Linux**: `ifconfig` ou `ip addr`

## Estrutura de Arquivos

```
Party-Jogos/
├── backend/
│   ├── src/
│   │   ├── game/
│   │   │   ├── game.service.ts    # Lógica do jogo
│   │   │   └── game.gateway.ts    # WebSocket Gateway
│   │   ├── app.module.ts
│   │   └── main.ts
│   ├── package.json
│   └── tsconfig.json
│
└── frontend/
    ├── lib/
    │   ├── screens/
    │   │   ├── home_screen.dart
    │   │   ├── create_room_screen.dart
    │   │   ├── join_room_screen.dart
    │   │   └── room_screen.dart
    │   ├── services/
    │   │   └── game_service.dart
    │   └── main.dart
    └── pubspec.yaml
```

## Solução de Problemas

### Backend não inicia
- Verifique se a porta 3000 está livre
- Certifique-se de que todas as dependências foram instaladas: `npm install`

### Frontend não conecta
- Verifique se o backend está rodando
- Confirme que o IP/porta estão corretos
- Verifique se há bloqueio de firewall

### Erro de dependências Flutter
```bash
flutter clean
flutter pub get
```

### Erro de dependências Node

**Windows PowerShell:**
```powershell
cd backend
Remove-Item -Recurse -Force node_modules, package-lock.json
npm install
```

**Linux/Mac/Bash:**
```bash
cd backend
rm -rf node_modules package-lock.json
npm install
```