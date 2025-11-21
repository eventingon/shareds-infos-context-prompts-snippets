@echo off
setlocal enabledelayedexpansion
echo ============================================
echo CONFIGURANDO TOKEN GITHUB
echo ============================================
echo.

cd /d "%~dp0"

REM Carregar variaveis do arquivo .env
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
    echo Configuracoes carregadas do .env
) else (
    echo ERRO: Arquivo .env nao encontrado!
    echo.
    echo Crie um arquivo .env com:
    echo   GITHUB_USER=seu-usuario
    echo   GITHUB_TOKEN=seu-token
    echo   GITHUB_REPO=nome-do-repositorio
    echo   GITHUB_OWNER=seu-usuario
    echo.
    echo Ou copie .env.example para .env e edite.
    pause
    exit /b 1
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

echo Configurando remote com token do .env...
git remote remove origin 2>nul
git remote add origin https://!GITHUB_USER!:!GITHUB_TOKEN!@github.com/!GITHUB_OWNER!/!GITHUB_REPO!.git

if errorlevel 1 (
    echo ERRO: Falha ao configurar remote!
    pause
    exit /b 1
)

echo.
echo ============================================
echo SUCESSO! Token configurado!
echo ============================================
echo.
echo Remote configurado com:
echo - Usuario: !GITHUB_USER!
echo - Repositorio: !GITHUB_REPO!
echo - Owner: !GITHUB_OWNER!
echo.
echo Agora voce pode fazer push:
echo   git push -u origin [sua-branch]
echo.
echo OU execute: commit-to-github.bat
echo.
pause

