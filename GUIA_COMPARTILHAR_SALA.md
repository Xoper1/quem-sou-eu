# 📱 Como Compartilhar Sala com Outro Celular - GUIA RÁPIDO

## ✅ Passo 1: Configuração (JÁ FEITO!)

O código já foi atualizado para usar seu IP: `192.168.100.110`

✅ Arquivos atualizados:
- `frontend/lib/screens/create_room_screen.dart`
- `frontend/lib/screens/join_room_screen.dart`

## 📋 Passo 2: Certifique-se que:

- ✅ Backend está rodando (`npm run start:dev` no terminal)
- ✅ Seu celular está na **mesma rede Wi-Fi** que seu computador
- ✅ App Flutter recompilado após a mudança

## 🚀 Passo 3: Compartilhar a Sala

### No Computador (Host):
1. Abra o app Flutter
2. Clique em **"Criar Sala"**
3. Digite seu nome e nome da sala
4. Anote o **ID da Sala** que aparece (ex: `abc-123-def-456`)

### No Celular (Jogador):
1. Abra o app Flutter (mesma rede Wi-Fi)
2. Clique em **"Entrar em Sala"**
3. Digite o **ID da Sala** que você anotou
4. Digite seu nome
5. Clique em **"Entrar"**

## ✅ Pronto!

Agora vocês devem aparecer na mesma sala e poder jogar juntos! 🎮

---

## 🐛 Se não funcionar:

### Teste 1: Verificar se o backend está acessível
No celular, abra o navegador e acesse:
```
http://192.168.100.110:3000
```

**Deve aparecer:** `Quem Sou Eu? - Backend API`

❌ Se não aparecer:
- Verifique se estão na mesma Wi-Fi
- Verifique se o firewall não está bloqueando

### Teste 2: Verificar o IP novamente
```powershell
ipconfig
```
Procure por "Endereço IPv4" e confirme se é `192.168.100.110`

Se o IP mudou, você precisa atualizar os 2 arquivos novamente!

### Teste 3: Firewall
No Windows, pode ser necessário permitir o Node.js no Firewall:
1. Painel de Controle → Firewall do Windows
2. Permitir um aplicativo pelo Firewall
3. Procure "Node.js" e marque

---

## 💡 Dica Pro:

Se o IP mudar frequentemente, você pode configurar um IP fixo no roteador. Mas isso é opcional e mais avançado.

---

## 📝 Checklist:

- [ ] Código atualizado com IP correto ✅ (já feito!)
- [ ] Backend rodando
- [ ] Celular na mesma Wi-Fi
- [ ] App recompilado
- [ ] ID da sala compartilhado
- [ ] Ambos na mesma sala

🎮 **Divirta-se jogando!**