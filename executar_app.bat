@echo off
setlocal

cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Ambiente virtual nao encontrado.
    echo Consulte o README.md.
    pause
    exit /b 1
)

".venv\Scripts\python.exe" -m streamlit run scripts/gerar_app_completo_v2.py --server.address=127.0.0.1 --server.port=8513 --browser.gatherUsageStats=false

exit /b %errorlevel%
