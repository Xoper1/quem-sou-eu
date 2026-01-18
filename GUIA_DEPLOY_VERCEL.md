# ☁️ Deploy na Vercel - Guia Completo

## ⚠️ Importante: WebSocket na Vercel

A Vercel é excelente para APIs REST, mas tem **limitações com WebSocket persistente**. Para nosso jogo que usa WebSocket em tempo real, temos algumas opções:

### Opções:

1. **Vercel + Serviço de WebSocket Separado** (Recomendado)
   - Vercel para API REST
   - Serviço como Pusher, Ably, ou Railway para WebSocket

2. **Vercel Edge Functions** (Experimental)
   - Suporte limitado a WebSocket
   - Pode não funcionar perfeitamente

3. **Alternativa: Railway/Render** (Melhor para WebSocket)
   - Suporte completo a WebSocket
   - Mais simples para nosso caso

**Vou mostrar como fazer deploy na Vercel**, mas também indicar alternativas melhores para WebSocket.

---

## 🚀 Opção 1: Deploy Completo na Vercel

### Passo 1: Preparar o Projeto

Crie o arquivo `backend/vercel.json`:

```json
{
  "version": 2,
  "builds": [
    {
      "src": "src/main.ts",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "src/main.ts"
    }
  ]
}
```

### Passo 2: Arquivos Criados ✅

Já foram criados os arquivos necessários:
- ✅ `backend/vercel.json` - Configuração da Vercel
- ✅ `backend/api/index.ts` - Handler serverless
- ✅ `backend/src/main.ts` - Ajustado para suportar PORT variável

**⚠️ IMPORTANTE**: WebSocket pode não funcionar perfeitamente na Vercel devido às limitações de serverless functions.

### Passo 3: Criar Conta na Vercel

1. Acesse: https://vercel.com/signup
2. Crie uma conta (pode usar GitHub)
3. Instale Vercel CLI:

```powershell
npm install -g vercel
```

### Passo 4: Fazer Deploy

```powershell
cd backend
vercel
```

Siga as instruções no terminal. Na primeira vez, você precisará fazer login.

### Passo 5: Deploy em Produção

```powershell
vercel --prod
```

Você receberá uma URL como: `https://seu-projeto.vercel.app`

---

## 🔧 Alternativa: Railway (MELHOR para WebSocket)

Railway suporta WebSocket nativamente e é mais simples!

### Passo 1: Criar Conta

1. Acesse: https://railway.app
2. Faça login com GitHub

### Passo 2: Criar Novo Projeto

1. Clique em "New Project"
2. Selecione "Deploy from GitHub repo"
3. Conecte seu repositório
4. Selecione a pasta `backend`

### Passo 3: Configurar

Railway detecta automaticamente Node.js e instala as dependências.

### Passo 4: Adicionar Variáveis (se necessário)

No dashboard do Railway:
- Settings → Variables
- Adicione variáveis de ambiente se necessário

### Passo 5: Deploy Automático!

Railway faz deploy automaticamente a cada push no GitHub.

Você receberá uma URL como: `https://seu-projeto.up.railway.app`

### Passo 6: Atualizar Flutter

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://seu-projeto.up.railway.app';
```

---

## 🌐 Alternativa: Render (Grátis e Suporta WebSocket)

### Passo 1: Criar Conta

1. Acesse: https://render.com
2. Faça login com GitHub

### Passo 2: Criar Web Service

1. Dashboard → "New +" → "Web Service"
2. Conecte seu repositório GitHub
3. Configure:
   - **Name**: `quem-sou-eu-backend`
   - **Root Directory**: `backend`
   - **Environment**: `Node`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm run start:prod`
   - **Plan**: Free

### Passo 3: Deploy

Clique em "Create Web Service"

Render fará o deploy automaticamente.

Você receberá uma URL como: `https://seu-projeto.onrender.com`

---

## 🔄 Deploy Manual via CLI (Vercel)

### Instalar Vercel CLI

```powershell
npm install -g vercel
```

### Login

```powershell
vercel login
```

### Deploy

```powershell
cd backend
vercel
```

### Deploy em Produção

```powershell
vercel --prod
```

---

## 📝 Configuração para Vercel (Serverless)

Se quiser usar Vercel mesmo assim, vamos ajustar o código:

### Criar `backend/api/index.ts` (Serverless Handler)

Este arquivo é necessário para Vercel serverless functions.

---

## 🎯 Recomendação Final

**Para WebSocket em tempo real:**

1. ⭐ **Railway** - Mais fácil, suporta WebSocket nativamente
2. ⭐ **Render** - Grátis, suporta WebSocket
3. ⚠️ **Vercel** - Limitado para WebSocket, melhor para REST API

**Para nosso jogo, recomendo Railway ou Render!**

---

## 📋 Checklist Deploy

### Railway/Render:
- [ ] Conta criada
- [ ] Repositório conectado
- [ ] Projeto configurado
- [ ] Deploy concluído
- [ ] URL copiada
- [ ] `frontend/lib/config.dart` atualizado
- [ ] App Flutter testado

### Vercel:
- [ ] Conta criada
- [ ] Vercel CLI instalado
- [ ] `vercel.json` criado
- [ ] Código ajustado para serverless
- [ ] Deploy concluído
- [ ] URL copiada
- [ ] `frontend/lib/config.dart` atualizado

---

## 🐛 Problemas Comuns

### WebSocket não funciona na Vercel
→ Use Railway ou Render (suportam WebSocket nativamente)

### Deploy falha
- Verifique se todas as dependências estão em `dependencies` (não `devDependencies`)
- Verifique se o build está passando localmente: `npm run build`

### Variáveis de ambiente
- Configure no dashboard da plataforma
- Para Vercel: Settings → Environment Variables

---

## 💡 Dica Pro

Para desenvolvimento, você pode usar:
- **Local**: Desenvolvimento no PC
- **Railway/Render**: Produção na nuvem

Basta trocar a URL no `config.dart`! 🚀