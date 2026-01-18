# 🚀 Guia Rápido de Deploy na Nuvem

## ⭐ Recomendação: Railway (Melhor para WebSocket)

### Por quê Railway?
- ✅ Suporta WebSocket nativamente
- ✅ Deploy automático via GitHub
- ✅ Grátis para começar
- ✅ Configuração simples

### Passo a Passo:

#### 1. Criar Conta
https://railway.app → Login com GitHub

#### 2. Criar Projeto
- New Project → Deploy from GitHub repo
- Selecione seu repositório
- Selecione pasta `backend`

#### 3. Deploy Automático! 🎉
Railway detecta automaticamente e faz deploy.

#### 4. Copiar URL
Você receberá: `https://seu-projeto.up.railway.app`

#### 5. Atualizar Flutter
**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://seu-projeto.up.railway.app';
```

**Pronto!** ✨

---

## 🌐 Alternativa: Render (Grátis)

### Passo a Passo:

#### 1. Criar Conta
https://render.com → Login com GitHub

#### 2. Criar Web Service
- New + → Web Service
- Conecte repositório
- Configure:
  - **Root Directory**: `backend`
  - **Build Command**: `npm install && npm run build`
  - **Start Command**: `npm run start:prod`
  - **Plan**: Free

#### 3. Deploy
Clique "Create Web Service"

#### 4. Copiar URL
Você receberá: `https://seu-projeto.onrender.com`

#### 5. Atualizar Flutter
Mesmo processo do Railway!

---

## ⚠️ Vercel (Limitado para WebSocket)

A Vercel funciona melhor para APIs REST. Para WebSocket, use Railway ou Render.

Se mesmo assim quiser usar Vercel:

```powershell
cd backend
npm install -g vercel
vercel login
vercel
vercel --prod
```

---

## 📋 Checklist Rápido

- [ ] Conta criada (Railway ou Render)
- [ ] Repositório conectado
- [ ] Deploy concluído
- [ ] URL copiada
- [ ] `frontend/lib/config.dart` atualizado
- [ ] App Flutter testado

**Tempo estimado: 5-10 minutos** ⏱️

---

## 🎯 Qual Escolher?

- **Railway**: Melhor para WebSocket, mais fácil
- **Render**: Grátis, boa para começar
- **Vercel**: Melhor para REST API (não recomendado para nosso caso)

**Recomendação: Railway** ⭐

Veja `GUIA_DEPLOY_VERCEL.md` para mais detalhes!