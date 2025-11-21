# 🔐 Configuração de Ambiente (.env)

Este projeto usa um arquivo `.env` para armazenar credenciais do GitHub de forma segura.

## 📋 Configuração Inicial

### 1. Criar arquivo .env

Copie o arquivo de exemplo:
```bash
copy .env.example .env
```

### 2. Editar .env

Abra o arquivo `.env` e preencha com suas credenciais:

```env
GITHUB_USER=seu-usuario-github
GITHUB_TOKEN=seu-token-aqui
GITHUB_REPO=nome-do-repositorio
GITHUB_OWNER=seu-usuario-github
```

### 3. Obter Token do GitHub

1. Acesse: https://github.com/settings/tokens
2. Clique em **"Generate new token"** → **"Generate new token (classic)"**
3. Nome: `Context Cache Repo`
4. Permissões: Marque **`repo`** (Full control of private repositories)
5. Clique em **"Generate token"**
6. **COPIE O TOKEN** e cole no `.env`

## ✅ Verificação

O arquivo `.env` está no `.gitignore` e **NÃO será commitado** no repositório.

Para verificar:
```bash
git check-ignore -v .env
```

Deve mostrar: `.gitignore:6:.env`

## 🚀 Uso

Após configurar o `.env`, execute:

```bash
commit-to-github.bat
```

O script carregará automaticamente as credenciais do arquivo `.env`.

## 🔒 Segurança

- ✅ `.env` está no `.gitignore`
- ✅ `.env.example` serve como template (pode ser commitado)
- ✅ Token nunca aparece no código ou histórico Git
- ⚠️ **NUNCA** commite o arquivo `.env`!

## 📝 Estrutura do .env

```env
# GitHub Configuration
GITHUB_USER=eventingon              # Seu usuário do GitHub
GITHUB_TOKEN=ghp_xxxxxxxxxxxxx      # Seu Personal Access Token
GITHUB_REPO=shareds-infos-...       # Nome do repositório
GITHUB_OWNER=eventingon             # Owner do repositório (geralmente igual ao USER)
```

---

**Pronto! Seu token está seguro e não será commitado! 🔐**

