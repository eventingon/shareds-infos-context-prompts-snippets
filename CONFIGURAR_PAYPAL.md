# 💳 Como Configurar Doações via PayPal

## ⚠️ Importante

O **PayPal.Me** não aceita email diretamente no link. Você tem duas opções:

1. **Criar um link PayPal.Me** (com username)
2. **Criar um botão de doação** (pode usar email)

---

## 📋 Opção 1: Criar Link PayPal.Me

### Passo a Passo Detalhado

1. **Acesse o site oficial:**
   - URL: [https://www.paypal.com/paypalme/](https://www.paypal.com/paypalme/)
   - OU: [https://www.paypal.com/pt/webapps/mpp/paypal-me](https://www.paypal.com/pt/webapps/mpp/paypal-me)

2. **Faça login na sua conta PayPal:**
   - Se não tiver conta, crie uma em: [https://www.paypal.com/signup](https://www.paypal.com/signup)

3. **Procure por "Criar o seu link" ou "Create your link":**
   - Pode estar na página inicial após login
   - Ou no menu: **Ferramentas** → **PayPal.Me**

4. **Escolha um username:**
   - Apenas letras e números (sem símbolos, hífens ou espaços)
   - Exemplos: `eventingon`, `raphael`, `sunraphael`
   - ⚠️ **Importante:** Uma vez criado, não pode ser alterado!

5. **Personalize (opcional):**
   - Adicione foto de perfil
   - Adicione descrição

6. **Ative o link:**
   - Revise e aceite os termos
   - Seu link será: `https://paypal.me/SEU_USERNAME`

### Se Não Encontrar a Opção

**Alternativas para acessar:**

- Tente: [https://www.paypal.com/myaccount/settings/paypalme](https://www.paypal.com/myaccount/settings/paypalme)
- Ou: [https://www.paypal.com/cgi-bin/webscr?cmd=\_paypal-me](https://www.paypal.com/cgi-bin/webscr?cmd=_paypal-me)
- No app PayPal: Menu → **Ferramentas** → **PayPal.Me**

---

## 🔄 Opção 2: Botão de Doação (RECOMENDADO - Mais Fácil)

Esta opção permite usar seu email diretamente e é mais fácil de configurar!

### Passo a Passo

1. **Acesse:**
   - [https://www.paypal.com/buttons](https://www.paypal.com/buttons)
   - OU: [https://www.paypal.com/cgi-bin/webscr?cmd=\_donate-button](https://www.paypal.com/cgi-bin/webscr?cmd=_donate-button)

2. **Escolha "Doar" (Donate):**
   - Clique em **"Criar botão"** ou **"Create Button"**

3. **Configure o botão:**
   - **Tipo:** Doação (Donation)
   - **Email da conta:** sun.raphael@gmail.com
   - **Valor:** Deixe em branco para valor livre OU defina valores fixos
   - **Moeda:** Escolha (USD, BRL, etc.)

4. **Personalize (opcional):**
   - Adicione título e descrição
   - Escolha estilo do botão

5. **Gere o código:**
   - Clique em **"Criar botão"** ou **"Create Button"**
   - Copie o **link direto** (não precisa do código HTML)

6. **Use o link gerado:**
   - Será algo como: `https://www.paypal.com/donate/?hosted_button_id=XXXXX`
   - Este link pode ser usado diretamente!

### Vantagens do Botão de Doação

- ✅ Pode usar email diretamente
- ✅ Mais fácil de configurar
- ✅ Permite valores livres ou fixos
- ✅ Não precisa criar username
- ✅ Funciona sem conta PayPal do doador (aceita cartão)

---

## 📝 Atualizar nos Arquivos

### Se usar PayPal.Me:

```markdown
[Donate via PayPal](https://paypal.me/SEU_USERNAME)
```

### Se usar Botão de Doação:

```markdown
[Donate via PayPal](https://www.paypal.com/donate/?hosted_button_id=SEU_ID)
```

**Arquivos para atualizar:**

1. `README.md` - Linha com link do PayPal
2. `SUPPORT.md` - Seção de PayPal
3. `.github/FUNDING.yml` - Seção custom

---

## 🆘 Problemas Comuns

### "Não encontro a opção PayPal.Me"

**Soluções:**

1. Verifique se está logado na conta PayPal
2. Tente acessar diretamente: [https://www.paypal.com/myaccount/settings/paypalme](https://www.paypal.com/myaccount/settings/paypalme)
3. Use a **Opção 2 (Botão de Doação)** - é mais fácil!

### "PayPal.Me não está disponível no meu país"

**Solução:**

- Use a **Opção 2 (Botão de Doação)** - funciona em mais países

### "Quero usar meu email diretamente"

**Solução:**

- Use a **Opção 2 (Botão de Doação)** - permite usar email

---

## ✅ Verificação

Teste o link:

1. Acesse o link no navegador (modo anônimo)
2. Deve abrir a página de pagamento do PayPal
3. Verifique se está associado à sua conta/email
4. Teste com um valor pequeno (se possível)

---

## 💡 Recomendação

**Use o Botão de Doação (Opção 2)** porque:

- ✅ Mais fácil de configurar
- ✅ Funciona com email
- ✅ Não precisa criar username
- ✅ Aceita cartão sem conta PayPal
- ✅ Mais flexível

---

**Pronto! Agora você pode receber doações via PayPal! 💰**

**Dúvidas?** Abra uma issue no repositório!
