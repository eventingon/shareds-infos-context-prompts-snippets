@echo off
setlocal enabledelayedexpansion
echo ============================================
echo COMMIT TO GITHUB - Context Cache Strategy
echo ============================================
echo.

cd /d "%~dp0"

REM Carregar variaveis do arquivo .env
echo [0/7] Carregando configuracoes do .env...
if exist .env (
    for /f "usebackq eol=# tokens=1,2 delims==" %%a in (".env") do (
        set "var_name=%%a"
        set "var_value=%%b"
        REM Remove espacos em branco
        for /f "tokens=*" %%i in ("!var_name!") do set "var_name=%%i"
        for /f "tokens=*" %%i in ("!var_value!") do set "var_value=%%i"
        if not "!var_name!"=="" (
            set "!var_name!=!var_value!"
        )
    )
    echo OK: Configuracoes carregadas
) else (
    echo AVISO: Arquivo .env nao encontrado!
    echo Criando .env a partir do exemplo...
    if exist .env.example (
        copy .env.example .env >nul
        echo Arquivo .env criado. Por favor, edite com suas credenciais.
        pause
        exit /b 1
    ) else (
        echo ERRO: Arquivo .env nao existe e .env.example tambem nao foi encontrado!
        echo Crie um arquivo .env com: GITHUB_USER, GITHUB_TOKEN, GITHUB_REPO, GITHUB_OWNER
        pause
        exit /b 1
    )
)

REM Verificar se as variaveis necessarias estao definidas
if "!GITHUB_USER!"=="" (
    echo ERRO: GITHUB_USER nao definido no .env!
    pause
    exit /b 1
)
if "!GITHUB_TOKEN!"=="" (
    echo ERRO: GITHUB_TOKEN nao definido no .env!
    pause
    exit /b 1
)
if "!GITHUB_REPO!"=="" (
    echo ERRO: GITHUB_REPO nao definido no .env!
    pause
    exit /b 1
)
if "!GITHUB_OWNER!"=="" (
    set GITHUB_OWNER=!GITHUB_USER!
)

echo [1/7] Verificando Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Git nao encontrado! Instale Git primeiro.
    pause
    exit /b 1
)
echo OK: Git encontrado

echo [2/7] Verificando GitHub CLI (opcional)...
gh --version >nul 2>&1
set HAS_GH=0
if not errorlevel 1 (
    echo OK: GitHub CLI encontrado
    set HAS_GH=1
) else (
    echo INFO: GitHub CLI nao encontrado (opcional)
)

echo [3/7] Inicializando Git (se necessario)...
if not exist .git (
    git init
    echo OK: Repositorio Git inicializado
) else (
    echo OK: Repositorio Git ja existe
)

echo [4/7] Configurando remote com autenticacao...
git remote remove origin 2>nul
REM Configurar remote com token do arquivo .env
git remote add origin https://!GITHUB_USER!:!GITHUB_TOKEN!@github.com/!GITHUB_OWNER!/!GITHUB_REPO!.git
echo OK: Remote configurado com autenticacao (usuario: !GITHUB_USER!)

echo [5/7] Adicionando arquivos...
git add .
echo OK: Arquivos adicionados

echo [6/7] Fazendo commit...
git commit -m "feat: initial commit - Context Cache Strategy implementation

Complete implementation of Context Cache Strategy to reduce 30-40%% of AI token costs:
- Context Cache implementation (TypeScript)
- Ready-to-use snippets for VS Code/Cursor
- Complete documentation
- Example scripts" 2>nul
if errorlevel 1 (
    echo INFO: Nenhuma alteracao para commitar ou commit ja existe
) else (
    echo OK: Commit realizado
)

echo [7/7] Enviando para GitHub...
REM Verificar qual branch esta ativa
for /f "tokens=*" %%b in ('git branch --show-current 2^>nul') do set CURRENT_BRANCH=%%b
if "!CURRENT_BRANCH!"=="" set CURRENT_BRANCH=main
echo Branch atual: !CURRENT_BRANCH!

REM Tentar push com token configurado no remote
echo Enviando branch !CURRENT_BRANCH! para GitHub...
git push -u origin !CURRENT_BRANCH! 2>&1
if errorlevel 1 (
    echo.
    echo ERRO: Falha ao fazer push!
    echo Verificando se precisa criar branch main...
    if /i not "!CURRENT_BRANCH!"=="main" (
        echo Criando e mudando para branch main...
        git branch -M main 2>nul
        git push -u origin main 2>&1
        if errorlevel 1 (
            goto :push_failed
        ) else (
            goto :push_success
        )
    ) else (
        goto :push_failed
    )
) else (
    goto :push_success
)

:push_success
echo.
echo ============================================
echo SUCESSO! Arquivos enviados para GitHub!
echo ============================================
echo.
echo Repositorio: https://github.com/!GITHUB_OWNER!/!GITHUB_REPO!
echo.
pause
exit /b 0

:push_failed
echo.
echo ============================================
echo ERRO 403: Falha na autenticacao!
echo ============================================
echo.
echo O erro 403 indica problema de autenticacao/permissao.
echo.
echo SOLUCOES DISPONIVEIS:
echo.
echo [OPCAO 1] Usar GitHub CLI (RECOMENDADO)
echo ----------------------------------------
echo 1. Instale GitHub CLI: https://cli.github.com/
echo 2. Execute: gh auth login
echo 3. Escolha: GitHub.com ^> HTTPS ^> Login with a web browser
echo 4. Execute este script novamente
echo.
echo [OPCAO 2] Usar Personal Access Token
echo ----------------------------------------
echo 1. Crie token em: https://github.com/settings/tokens
echo 2. Permissoes necessarias: repo (Full control of private repositories)
echo 3. Configure credenciais:
echo    git config --global credential.helper manager
echo 4. Ao fazer push, use como senha: SEU_TOKEN_AQUI
echo    (usuario: seu-usuario-github)
echo.
echo [OPCAO 3] Usar SSH (Alternativa)
echo ----------------------------------------
echo 1. Gere chave SSH: ssh-keygen -t ed25519 -C "seu-email@example.com"
echo 2. Adicione ao GitHub: https://github.com/settings/keys
echo 3. Altere remote para SSH:
echo    git remote set-url origin git@github.com:!GITHUB_OWNER!/!GITHUB_REPO!.git
echo 4. Execute este script novamente
echo.
echo [OPCAO 4] Commit Manual
echo ----------------------------------------
echo Siga as instrucoes em: COMMIT_MANUAL.md
echo.
echo ============================================
echo.
pause
exit /b 1

