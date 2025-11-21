@echo off
echo ============================================
echo COMMIT TO GITHUB - Context Cache Strategy
echo ============================================
echo.

cd /d "%~dp0"

echo [1/6] Verificando Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Git nao encontrado! Instale Git primeiro.
    pause
    exit /b 1
)

echo [2/6] Inicializando Git (se necessario)...
if not exist .git (
    git init
)

echo [3/6] Configurando remote...
git remote remove origin 2>nul
git remote add origin https://github.com/eventingon/shareds-infos-context-prompts-snippets.git

echo [4/6] Adicionando arquivos...
git add .

echo [5/6] Fazendo commit...
git commit -m "feat: initial commit - Context Cache Strategy implementation

Complete implementation of Context Cache Strategy to reduce 30-40%% of AI token costs:
- Context Cache implementation (TypeScript)
- Ready-to-use snippets for VS Code/Cursor
- Complete documentation
- Example scripts"

echo [6/6] Enviando para GitHub...
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo ============================================
    echo ERRO: Falha ao fazer push!
    echo ============================================
    echo.
    echo Possiveis causas:
    echo - Autenticacao necessaria (use GitHub CLI ou token)
    echo - Repositorio ja existe com conteudo
    echo.
    echo Solucao:
    echo 1. Configure autenticacao: git config --global credential.helper manager
    echo 2. Ou use GitHub CLI: gh auth login
    echo 3. Ou faca push manualmente seguindo COMMIT_MANUAL.md
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo SUCESSO! Arquivos enviados para GitHub!
echo ============================================
echo.
echo Repositorio: https://github.com/eventingon/shareds-infos-context-prompts-snippets
echo.
pause

