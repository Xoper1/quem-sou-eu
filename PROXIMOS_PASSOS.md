# 🎯 Próximos Passos - Guia Rápido

## ✅ O que já foi feito:
- ✅ Backend NestJS criado e configurado
- ✅ Frontend Flutter criado e configurado
- ✅ Dependências do backend instaladas
- ✅ Dependências do Flutter instaladas
- ✅ Servidor backend iniciado (em background)

## 🚀 Próximos Passos:

### 1. Verificar se o Backend está Rodando

Abra um navegador e acesse: `http://localhost:3000`

Você deve ver a mensagem: `Quem Sou Eu? - Backend API`

**Se o servidor não estiver rodando**, execute:
```powershell
cd backend
npm run start:dev
```

### 2. Testar o Frontend Flutter

**Opção A: Emulador/Dispositivo Android/iOS**
```powershell
cd frontend
flutter run
```

**Opção B: Web (mais rápido para testar)**
```powershell
cd frontend
flutter run -d chrome
```

**Opção C: Desktop Windows**
```powershell
cd frontend
flutter run -d windows
```

### 3. Testar o Jogo

1. **Abra o app Flutter** (acima)

2. **Criar uma Sala:**
   - Clique em "Criar Sala"
   - Digite seu nome e o nome da sala
   - Anote o **ID da Sala** que aparece

3. **Conectar outro Jogador:**
   - Em outro dispositivo/emulador ou aba do navegador
   - Abra o app novamente
   - Clique em "Entrar em Sala"
   - Digite o ID da sala e seu nome

4. **Iniciar o Jogo:**
   - O host (criador da sala) clica em "Iniciar Jogo"
   - Cada jogador verá seu personagem
   - Durante seu turno, faça palpites!

### 4. Testar em Múltiplos Dispositivos

Se quiser testar em dispositivos físicos diferentes na mesma rede:

1. **Descubra seu IP local:**
   ```powershell
   ipconfig
   ```
   Procure por "Endereço IPv4" (ex: 192.168.1.100)

2. **Atualize o IP no Flutter:**
   - Abra `frontend/lib/screens/create_room_screen.dart`
   - Abra `frontend/lib/screens/join_room_screen.dart`
   - Substitua `http://localhost:3000` por `http://SEU_IP:3000`
   - Exemplo: `http://192.168.1.100:3000`

3. **No backend**, certifique-se que o CORS está configurado (já está ✅)

### 5. Verificar Logs e Debug

**Backend (terminal onde está rodando):**
- Verá mensagens de conexão: `Cliente conectado: xxx`

**Flutter (console do app):**
- Verá mensagens: `Conectado ao servidor`

### 6. Próximas Melhorias (Opcional)

- [ ] Adicionar mais personagens
- [ ] Melhorar UI/UX
- [ ] Adicionar animações
- [ ] Sistema de histórico de jogos
- [ ] Rankings
- [ ] Tempo limite para turnos
- [ ] Modo espectador

## 🐛 Solução de Problemas Comuns

### Backend não inicia
```powershell
cd backend
npm install
npm run start:dev
```

### Flutter não conecta ao backend
- Verifique se o backend está rodando
- Verifique a URL no código (localhost ou IP)
- Verifique firewall/antivírus

### Erro de dependências Flutter
```powershell
cd frontend
flutter clean
flutter pub get
```

### Porta 3000 já em uso
```powershell
# Encontrar processo usando a porta 3000
netstat -ano | findstr :3000

# Matar o processo (substitua PID pelo número encontrado)
taskkill /PID <PID> /F
```

## 📚 Recursos Úteis

- **Flutter Docs**: https://flutter.dev/docs
- **NestJS Docs**: https://docs.nestjs.com
- **Socket.IO**: https://socket.io/docs

## 🎮 Divirta-se jogando!

O jogo está pronto para uso! Basta seguir os passos acima e começar a jogar.