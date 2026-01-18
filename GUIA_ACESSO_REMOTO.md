# 🌐 Como Acessar Remotamente - Guia Completo

## 🎯 Opções Disponíveis

### Opção 1: ngrok (RECOMENDADO - Mais Fácil) ⭐
### Opção 2: localtunnel (Alternativa Grátis)
### Opção 3: Port Forwarding no Roteador (Mais Complexo)
### Opção 4: Deploy na Nuvem (Melhor para Produção)

---

## 🚀 Opção 1: Usando ngrok (Mais Fácil)

### Passo 1: Instalar ngrok

1. Baixe em: https://ngrok.com/download
2. Extraia o arquivo
3. Adicione ao PATH ou coloque na pasta do projeto

**Ou via PowerShell:**
```powershell
# Usando Chocolatey (se tiver instalado)
choco install ngrok

# Ou baixe manualmente do site
```

### Passo 2: Criar conta (Grátis)

1. Acesse: https://dashboard.ngrok.com/signup
2. Crie uma conta grátis
3. Copie seu **authtoken** da dashboard

### Passo 3: Configurar ngrok

```powershell
ngrok config add-authtoken SEU_AUTHTOKEN_AQUI
```

### Passo 4: Iniciar túnel (Método Automático - RECOMENDADO)

**Use o script automático:**
```powershell
.\start-ngrok.ps1
```

Isso iniciará o backend e ngrok automaticamente!

**Ou manualmente:**
```powershell
# Terminal 1: Backend
cd backend
npm run start:dev

# Terminal 2: ngrok
ngrok http 3000
```

Você verá algo como:
```
Forwarding    https://abc123.ngrok.io -> http://localhost:3000
```

### Passo 5: Atualizar configuração (FÁCIL!)

Agora você só precisa atualizar **1 arquivo**:

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://abc123.ngrok.io';
```

⚠️ **IMPORTANTE**: Cada vez que você reiniciar o ngrok, a URL muda (na versão grátis). Você precisará atualizar o arquivo `config.dart` novamente.

💡 **Solução**: Use um domínio fixo no plano pago do ngrok, ou automatize com script.

---

## 🔧 Opção 2: Usando localtunnel (Grátis e Simples)

### Passo 1: Instalar localtunnel (Automático)

**Use o script automático:**
```powershell
.\start-localtunnel.ps1
```

Isso instalará e iniciará tudo automaticamente!

**Ou manualmente:**
```powershell
npm install -g localtunnel
```

### Passo 2: Iniciar túnel

**Método Automático:**
```powershell
.\start-localtunnel.ps1
```

**Ou manualmente:**
```powershell
# Terminal 1: Backend
cd backend
npm run start:dev

# Terminal 2: localtunnel
lt --port 3000
```

Você verá algo como:
```
your url is: https://random-name.loca.lt
```

### Passo 3: Atualizar configuração

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://random-name.loca.lt';
```

⚠️ **Nota**: Na primeira vez, pode pedir para abrir no navegador para confirmar.

---

## 🌍 Opção 3: Port Forwarding (Acesso Permanente)

### Requisitos:
- Acesso ao roteador (admin)
- IP público estático ou dinâmico com DDNS

### Passo 1: Descobrir IP Público

Acesse: https://whatismyipaddress.com/

### Passo 2: Configurar Port Forwarding

1. Acesse o painel do roteador (geralmente `192.168.1.1` ou `192.168.0.1`)
2. Vá em "Port Forwarding" ou "Virtual Server"
3. Configure:
   - **Porta Externa**: 3000 (ou outra)
   - **IP Interno**: IP do seu PC (ex: `192.168.100.110`)
   - **Porta Interna**: 3000
   - **Protocolo**: TCP

### Passo 3: Atualizar configuração

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'http://123.45.67.89:3000';
```

⚠️ **IMPORTANTE**: 
- Isso expõe seu servidor na internet
- Configure firewall adequadamente
- Use HTTPS em produção

---

## ☁️ Opção 4: Deploy na Nuvem (Melhor para Produção)

### Opções de Deploy:

#### A) Railway.app ⭐ (RECOMENDADO - Suporta WebSocket)
1. Crie conta: https://railway.app
2. Conecte repositório GitHub
3. Selecione pasta `backend`
4. Deploy automático!
5. **Arquivo `railway.json` já está configurado!**

Veja: `DEPLOY_GUIA_RAPIDO.md` ou `GUIA_DEPLOY_VERCEL.md`

#### B) Render.com (Grátis - Suporta WebSocket)
1. Crie conta: https://render.com
2. Conecte repositório
3. Configure Web Service (pasta `backend`)
4. Deploy!
5. **Arquivo `render.yaml` já está configurado!**

#### C) Vercel (Limitado para WebSocket)
⚠️ Vercel tem limitações com WebSocket persistente. 
Para nosso jogo, prefira Railway ou Render.
Mais detalhes: `GUIA_DEPLOY_VERCEL.md`

### Depois do Deploy:

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://seu-app.railway.app';
```

---

## 🔄 Arquivo de Configuração Centralizado

Agora existe um arquivo `frontend/lib/config.dart` que centraliza todas as configurações!

**Basta atualizar este arquivo** quando mudar de ambiente:

```dart
class AppConfig {
  static const String serverUrl = 'SUA_URL_AQUI';
}
```

Isso elimina a necessidade de atualizar múltiplos arquivos! 🎉

---

## 📱 Para Acessar no Celular Remotamente

### Com ngrok/localtunnel:
1. Execute o script `start-ngrok.ps1` ou `start-localtunnel.ps1`
2. Copie a URL do túnel (ex: `https://abc123.ngrok.io`)
3. Atualize `frontend/lib/config.dart` com essa URL
4. Recompile o app Flutter
5. Compartilhe a URL - Qualquer pessoa pode acessar de qualquer lugar!

### Com Port Forwarding:
1. Configure port forwarding no roteador
2. Atualize `frontend/lib/config.dart` com seu IP público
3. Compartilhe seu IP público (ex: `http://123.45.67.89:3000`)
4. ⚠️ Cuidado com segurança!

---

## 🔒 Segurança Importante

### Para Produção:
- ✅ Use HTTPS
- ✅ Implemente autenticação
- ✅ Configure rate limiting
- ✅ Use variáveis de ambiente para secrets
- ✅ Monitore logs

### Para Desenvolvimento/Teste:
- ⚠️ ngrok/localtunnel são seguros para testes
- ⚠️ Port forwarding expõe seu servidor - use apenas em redes confiáveis

---

## 🎯 Recomendação

### Para Teste Rápido:
→ Use **ngrok** (mais fácil e seguro)

### Para Produção:
→ Use **Deploy na Nuvem** (Railway, Render, etc.)

---

## 📋 Checklist

### Com ngrok:
- [ ] ngrok instalado
- [ ] Conta criada e authtoken configurado
- [ ] Script executado (`.\start-ngrok.ps1`) ou túnel iniciado manualmente
- [ ] URL copiada
- [ ] `frontend/lib/config.dart` atualizado
- [ ] App recompilado

### Com Port Forwarding:
- [ ] IP público descoberto
- [ ] Port forwarding configurado no roteador
- [ ] Firewall configurado
- [ ] `frontend/lib/config.dart` atualizado
- [ ] App recompilado

---

## 🐛 Problemas Comuns

### ngrok: "Session expired"
- A versão grátis tem limites de tempo
- Reinicie o túnel

### Port Forwarding: Não conecta
- Verifique firewall do Windows
- Verifique se o IP público está correto
- Verifique configuração do roteador

### localtunnel: "tunnel not found"
- Reinicie o túnel
- Pode precisar abrir no navegador primeiro

---

## ✅ Configuração Centralizada (JÁ CRIADO!)

O arquivo `frontend/lib/config.dart` já foi criado e configurado!

Agora você só precisa atualizar **1 arquivo** para mudar a URL do servidor. Muito mais fácil! 🎉

**Exemplo de uso:**
```dart
// Em qualquer lugar do código
_gameService.connect(AppConfig.serverUrl);
```

---

**Escolha a opção que melhor se adapta às suas necessidades!** 🚀