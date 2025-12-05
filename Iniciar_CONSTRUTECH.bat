@echo off
echo ========================================
echo    CONSTRUTECH - Inicio Rapido
echo ========================================
echo.
echo Iniciando servidor de desarrollo...
echo.

cd /d "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

echo Abriendo navegador en 3 segundos...
timeout /t 3 /nobreak >nul

start http://localhost:5173

echo.
echo ========================================
echo  Aplicacion iniciada correctamente!
echo  URL: http://localhost:5173/
echo ========================================
echo.
echo Presiona Ctrl+C para detener el servidor
echo.

npm run dev
