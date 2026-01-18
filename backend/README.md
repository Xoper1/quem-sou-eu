# Quem Sou Eu? - Backend

Backend do jogo "Quem Sou Eu?" desenvolvido em NestJS com WebSocket para comunicação em tempo real.

## Instalação

```bash
npm install
```

## Execução

```bash
# Desenvolvimento
npm run start:dev

# Produção
npm run build
npm run start:prod
```

O servidor estará rodando em `http://localhost:3000`

## Funcionalidades

- Criação de salas de jogo
- Sistema de jogadores e host
- Comunicação em tempo real via WebSocket
- Sistema de turnos
- Distribuição aleatória de personagens
- Sistema de pontuação
- Chat em tempo real

## Eventos WebSocket

### Cliente → Servidor

- `createRoom`: Criar uma nova sala
- `joinRoom`: Entrar em uma sala existente
- `startGame`: Iniciar o jogo (apenas host)
- `makeGuess`: Fazer um palpite
- `nextTurn`: Passar para o próximo turno
- `getRoom`: Obter informações da sala
- `endGame`: Finalizar o jogo
- `resetGame`: Resetar o jogo
- `sendMessage`: Enviar mensagem no chat

### Servidor → Cliente

- `roomCreated`: Sala criada com sucesso
- `joinedRoom`: Entrou na sala
- `roomUpdated`: Sala foi atualizada
- `gameStarted`: Jogo iniciado
- `newCharacter`: Novo personagem atribuído
- `guessResult`: Resultado do palpite
- `gameEnded`: Jogo finalizado
- `gameReset`: Jogo resetado
- `messageReceived`: Mensagem recebida no chat
- `roomClosed`: Sala fechada