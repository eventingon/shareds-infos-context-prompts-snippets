# 🔧 Como Resolver o Erro 403 no GitHub

O erro **403 (Forbidden)** ocorre quando há problema de autenticação ou permissões ao tentar fazer push para o GitHub.

## 🎯 Soluções Rápidas

### ✅ Opção 1: GitHub CLI (Mais Fácil - RECOMENDADO)

1. **Instale GitHub CLI:**
   - Acesse: https://cli.github.com/
   - Baixe e instale para Windows

2. **Autentique:**
   ```bash
   gh auth login
   ```
   - Escolha: `GitHub.com`
   - Escolha: `HTTPS`
   - Escolha: `Login with a web browser`
   - Siga as instruções na tela

3. **Execute o script novamente:**
   ```bash
   commit-to-github.bat
   ```

**OU use o script auxiliar:**
```bash
setup-github-auth.bat
```
Escolha opção `[1]` para configurar GitHub CLI automaticamente.

---

### ✅ Opção 2: Personal Access Token

1. **Crie um token:**
   - Acesse: https://github.com/settings/tokens
   - Clique em **"Generate new token"** → **"Generate new token (classic)"**
   - Nome: `Context Cache Repo`
   - Permissões: Marque **`repo`** (Full control of private repositories)
   - Clique em **"Generate token"**
   - **COPIE O TOKEN** (você não verá novamente!)

2. **Configure credenciais:**
   ```bash
   git config --global credential.helper manager
   ```

3. **Faça push manualmente:**
   ```bash
   git push -u origin main
   ```
   - **Usuário:** seu-usuario-github
   - **Senha:** COLE_O_TOKEN_AQUI

4. **OU use o script auxiliar:**
   ```bash
   setup-github-auth.bat
   ```
   Escolha opção `[2]` para configurar credential helper.

---

### ✅ Opção 3: SSH (Alternativa Segura)

1. **Gere chave SSH:**
   ```bash
   ssh-keygen -t ed25519 -C "seu-email@example.com"
   ```
   - Pressione Enter para aceitar local padrão
   - (Opcional) Digite uma senha para a chave

2. **Copie a chave pública:**
   ```bash
   type %USERPROFILE%\.ssh\id_ed25519.pub
   ```
   - Copie TODO o conteúdo exibido

3. **Adicione ao GitHub:**
   - Acesse: https://github.com/settings/keys
   - Clique em **"New SSH key"**
   - Título: `Context Cache Repo`
   - Cole a chave pública
   - Clique em **"Add SSH key"**

4. **Configure remote para SSH:**
   ```bash
   git remote set-url origin git@github.com:eventingon/shareds-infos-context-prompts-snippets.git
   ```

5. **Execute o script novamente:**
   ```bash
   commit-to-github.bat
   ```

**OU use o script auxiliar:**
```bash
setup-github-auth.bat
```
Escolha opção `[3]` para configurar SSH automaticamente.

---

## 🔍 Verificar Status de Autenticação

Execute o script auxiliar para verificar o status:

```bash
setup-github-auth.bat
```

Escolha opção `[4]` para ver o status de todas as autenticações configuradas.

---

## ❓ Problemas Comuns

### "Repository not found" ou "Permission denied"

- Verifique se você tem acesso ao repositório: `https://github.com/eventingon/shareds-infos-context-prompts-snippets`
- Se o repositório não existe, crie-o primeiro no GitHub
- Verifique se você está autenticado com a conta correta

### "Token expired" ou "Invalid credentials"

- Gere um novo token em: https://github.com/settings/tokens
- Remova credenciais antigas:
  ```bash
  git credential-manager-core erase
  ```
  Digite: `https://github.com` e pressione Enter duas vezes
- Configure novamente usando uma das opções acima

### "SSH connection refused"

- Verifique se a chave SSH foi adicionada ao GitHub
- Teste a conexão:
  ```bash
  ssh -T git@github.com
  ```
- Se não funcionar, verifique se está usando a chave correta:
  ```bash
  ssh-add %USERPROFILE%\.ssh\id_ed25519
  ```

---

## 📝 Commit Manual (Alternativa)

Se nenhuma das opções acima funcionar, siga o guia manual:

```bash
# Ver instruções detalhadas
type COMMIT_MANUAL.md
```

---

## ✅ Teste Rápido

Após configurar autenticação, teste com:

```bash
git push -u origin main
```

Se funcionar, você verá:
```
Enumerating objects: X, done.
Counting objects: 100% (X/X), done.
...
To https://github.com/eventingon/shareds-infos-context-prompts-snippets.git
 * [new branch]      main -> main
```

---

**Pronto! Agora você pode fazer push sem erro 403! 🚀**

