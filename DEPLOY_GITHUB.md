# 📤 Deploy no GitHub - Guia Completo

## 🎯 Objetivo

Publicar o código no GitHub e conectar com serviços de deploy (Railway, Render, etc) para ter o backend na nuvem.

---

## ✅ Passo 1: Criar Repositório Git Local

```powershell
# Navegar para a raiz do projeto
cd d:\Party-Jogos

# Inicializar Git (se ainda não foi feito)
git init

# Adicionar todos os arquivos
git add .

# Primeiro commit
git commit -m "Initial commit: Jogo Quem Sou Eu? com NestJS e Flutter"
```

---

## 📝 Passo 2: Criar Repositório no GitHub

### Opção A: Via Site (Mais Fácil)

1. Acesse: https://github.com/new
2. Preencha:
   - **Repository name**: `quem-sou-eu-jogo` (ou outro nome)
   - **Description**: "Jogo multiplayer Quem Sou Eu? - NestJS + Flutter"
   - **Visibility**: Escolha Public ou Private
   - **NÃO marque** "Add a README file" (já temos um)
   - **NÃO marque** "Add .gitignore" (já temos um)
3. Clique em **"Create repository"**

### Opção B: Via GitHub CLI

```powershell
# Instalar GitHub CLI (se não tiver)
# Baixe de: https://cli.github.com

# Login
gh auth login

# Criar repositório
gh repo create quem-sou-eu-jogo --public --source=. --remote=origin --push
```

---

## 🔗 Passo 3: Conectar e Fazer Push

### Se criou via Site:

Você verá instruções no GitHub, mas aqui está o comando:

```powershell
# Adicionar remote (substitua SEU_USUARIO pelo seu usuário do GitHub)
git remote add origin https://github.com/SEU_USUARIO/quem-sou-eu-jogo.git

# Renomear branch para main (se necessário)
git branch -M main

# Fazer push
git push -u origin main
```

### Se criou via CLI:

Já deve estar conectado! Apenas:

```powershell
git push -u origin main
```

---

## ☁️ Passo 4: Fazer Deploy na Nuvem

Agora que o código está no GitHub, você pode fazer deploy!

### Opção A: Railway (RECOMENDADO) ⭐

1. Acesse: https://railway.app
2. Login com GitHub
3. **"New Project"** → **"Deploy from GitHub repo"**
4. Selecione seu repositório: `quem-sou-eu-jogo`
5. Railway vai detectar automaticamente
6. **IMPORTANTE**: Configure o **Root Directory** como `backend`
   - Settings → Service → Root Directory → `backend`
7. Deploy automático! 🎉

Você receberá uma URL como: `https://seu-projeto.up.railway.app`

### Opção B: Render

1. Acesse: https://render.com
2. Login com GitHub
3. **"New +"** → **"Web Service"**
4. Conecte seu repositório: `quem-sou-eu-jogo`
5. Configure:
   - **Name**: `quem-sou-eu-backend`
   - **Root Directory**: `backend`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm run start:prod`
   - **Plan**: Free
6. **"Create Web Service"**

Você receberá uma URL como: `https://seu-projeto.onrender.com`

---

## 🔄 Passo 5: Atualizar Flutter

Depois do deploy, atualize o arquivo de configuração:

**`frontend/lib/config.dart`:**
```dart
static const String serverUrl = 'https://seu-projeto.up.railway.app';
// ou
// static const String serverUrl = 'https://seu-projeto.onrender.com';
```

---

## 📋 Checklist Completo

### Git & GitHub:
- [ ] Repositório Git inicializado localmente
- [ ] Primeiro commit feito
- [ ] Repositório criado no GitHub
- [ ] Remote adicionado
- [ ] Código enviado (push) para GitHub

### Deploy:
- [ ] Conta criada no Railway/Render
- [ ] Repositório conectado
- [ ] Root Directory configurado como `backend`
- [ ] Deploy concluído
- [ ] URL copiada
- [ ] `frontend/lib/config.dart` atualizado
- [ ] App Flutter testado

---

## 🐛 Problemas Comuns

### Erro de autenticação no push
```powershell
# Use token de acesso pessoal
# Vá em: GitHub → Settings → Developer settings → Personal access tokens
# Crie um token com permissões "repo"
git remote set-url origin https://SEU_TOKEN@github.com/SEU_USUARIO/quem-sou-eu-jogo.git
```

### Branch não encontrada
```powershell
git branch -M main
git push -u origin main
```

### Root Directory não configurado
No Railway/Render, configure:
- **Settings** → **Root Directory** → `backend`

---

## 💡 Dicas

1. **Commits frequentes**: Faça commits regulares conforme desenvolve
2. **Mensagens claras**: Use mensagens descritivas nos commits
3. **.gitignore**: Já está configurado para ignorar node_modules, build, etc
4. **Branch main**: Use a branch `main` como padrão

---

## 🎉 Pronto!

Agora seu código está no GitHub e o backend está na nuvem! 

Qualquer pessoa pode clonar seu repositório e o deploy é automático a cada push! 🚀

---

## 📚 Próximos Passos

- [ ] Configurar deploy automático no Railway/Render
- [ ] Adicionar variáveis de ambiente se necessário
- [ ] Configurar domínio customizado (opcional)
- [ ] Adicionar CI/CD (opcional)