@echo off
echo ============================================
echo CONFIGURACAO DE AUTENTICACAO GITHUB
echo ============================================
echo.
echo Este script ajuda a configurar autenticacao no GitHub
echo para resolver o erro 403 no commit-to-github.bat
echo.
echo Escolha uma opcao:
echo.
echo [1] Configurar GitHub CLI (RECOMENDADO)
echo [2] Configurar Credential Helper (Windows)
echo [3] Configurar SSH
echo [4] Ver status de autenticacao
echo [5] Sair
echo.
set /p choice="Digite o numero da opcao: "

if "%choice%"=="1" goto :setup_gh_cli
if "%choice%"=="2" goto :setup_credential_helper
if "%choice%"=="3" goto :setup_ssh
if "%choice%"=="4" goto :check_status
if "%choice%"=="5" goto :end
goto :invalid_choice

:setup_gh_cli
echo.
echo ============================================
echo CONFIGURANDO GITHUB CLI
echo ============================================
echo.
gh --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: GitHub CLI nao encontrado!
    echo.
    echo Instale GitHub CLI:
    echo 1. Acesse: https://cli.github.com/
    echo 2. Baixe e instale para Windows
    echo 3. Execute este script novamente
    echo.
    pause
    exit /b 1
)

echo GitHub CLI encontrado!
echo.
echo Iniciando processo de autenticacao...
echo.
gh auth login
if errorlevel 1 (
    echo.
    echo ERRO: Falha na autenticacao!
    pause
    exit /b 1
)

echo.
echo ============================================
echo SUCESSO! GitHub CLI configurado!
echo ============================================
echo.
echo Agora voce pode executar commit-to-github.bat
echo.
pause
goto :end

:setup_credential_helper
echo.
echo ============================================
echo CONFIGURANDO CREDENTIAL HELPER
echo ============================================
echo.
echo Configurando Git Credential Manager...
git config --global credential.helper manager
if errorlevel 1 (
    echo ERRO: Falha ao configurar credential helper!
    pause
    exit /b 1
)

echo.
echo ============================================
echo SUCESSO! Credential Helper configurado!
echo ============================================
echo.
echo PROXIMOS PASSOS:
echo 1. Crie um Personal Access Token:
echo    https://github.com/settings/tokens
echo.
echo 2. Permissoes necessarias: repo (Full control)
echo.
echo 3. Ao fazer push, use:
echo    Usuario: seu-usuario-github
echo    Senha: SEU_TOKEN_AQUI
echo.
echo 4. Execute commit-to-github.bat
echo.
pause
goto :end

:setup_ssh
echo.
echo ============================================
echo CONFIGURANDO SSH
echo ============================================
echo.
echo Verificando se ja existe chave SSH...
if exist "%USERPROFILE%\.ssh\id_ed25519.pub" (
    echo Chave SSH encontrada!
    echo.
    echo Sua chave publica:
    type "%USERPROFILE%\.ssh\id_ed25519.pub"
    echo.
    echo Adicione esta chave ao GitHub:
    echo https://github.com/settings/keys
    echo.
    echo Clique em "New SSH key" e cole o conteudo acima
    echo.
) else (
    echo Nenhuma chave SSH encontrada.
    echo.
    set /p email="Digite seu email do GitHub: "
    if "!email!"=="" (
        echo ERRO: Email nao pode ser vazio!
        pause
        exit /b 1
    )
    
    echo.
    echo Gerando chave SSH...
    ssh-keygen -t ed25519 -C "!email!" -f "%USERPROFILE%\.ssh\id_ed25519" -N ""
    if errorlevel 1 (
        echo ERRO: Falha ao gerar chave SSH!
        pause
        exit /b 1
    )
    
    echo.
    echo ============================================
    echo CHAVE SSH GERADA COM SUCESSO!
    echo ============================================
    echo.
    echo Sua chave publica:
    type "%USERPROFILE%\.ssh\id_ed25519.pub"
    echo.
    echo PROXIMOS PASSOS:
    echo 1. Copie a chave acima (todo o conteudo)
    echo 2. Acesse: https://github.com/settings/keys
    echo 3. Clique em "New SSH key"
    echo 4. Cole a chave e salve
    echo.
)

echo.
echo Configurando remote para usar SSH...
cd /d "%~dp0"
git remote remove origin 2>nul
git remote add origin git@github.com:eventingon/shareds-infos-context-prompts-snippets.git
echo OK: Remote configurado para SSH

echo.
echo ============================================
echo CONFIGURACAO SSH COMPLETA!
echo ============================================
echo.
echo Apos adicionar a chave no GitHub, execute commit-to-github.bat
echo.
pause
goto :end

:check_status
echo.
echo ============================================
echo STATUS DE AUTENTICACAO
echo ============================================
echo.

echo [GitHub CLI]
gh --version >nul 2>&1
if not errorlevel 1 (
    gh auth status
) else (
    echo GitHub CLI nao instalado
)
echo.

echo [Git Credential Helper]
git config --global credential.helper
echo.

echo [SSH Keys]
if exist "%USERPROFILE%\.ssh\id_ed25519.pub" (
    echo Chave SSH encontrada: %USERPROFILE%\.ssh\id_ed25519.pub
) else (
    echo Nenhuma chave SSH encontrada
)
echo.

echo [Git Remote]
cd /d "%~dp0"
git remote -v 2>nul
echo.

pause
goto :end

:invalid_choice
echo.
echo Opcao invalida! Tente novamente.
echo.
pause
goto :end

:end
exit /b 0

