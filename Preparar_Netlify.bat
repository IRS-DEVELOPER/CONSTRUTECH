@echo off
echo ========================================
echo   CONSTRUTECH - Preparar para Netlify
echo ========================================
echo.

cd /d "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

echo Verificando Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo [ERROR] Git no esta instalado.
    echo Por favor descarga Git desde: https://git-scm.com/downloads
    echo.
    pause
    exit /b 1
)

echo [OK] Git esta instalado
echo.

echo ========================================
echo  Paso 1: Inicializar Git
echo ========================================
echo.

git init
if errorlevel 1 (
    echo [INFO] Git ya estaba inicializado
) else (
    echo [OK] Git inicializado
)

echo.
echo ========================================
echo  Paso 2: Agregar archivos
echo ========================================
echo.

git add .
echo [OK] Archivos agregados

echo.
echo ========================================
echo  Paso 3: Crear commit inicial
echo ========================================
echo.

git commit -m "Initial commit - CONSTRUTECH app"
if errorlevel 1 (
    echo [INFO] Ya existe un commit o no hay cambios
) else (
    echo [OK] Commit creado
)

echo.
echo ========================================
echo  Paso 4: Construir para produccion
echo ========================================
echo.

echo Construyendo aplicacion...
call npm run build

if errorlevel 1 (
    echo.
    echo [ERROR] La construccion fallo
    echo Revisa los errores arriba
    pause
    exit /b 1
)

echo.
echo [OK] Construccion exitosa!
echo.

echo ========================================
echo  SIGUIENTE PASO
echo ========================================
echo.
echo 1. Crea un repositorio en GitHub:
echo    https://github.com/new
echo.
echo 2. Ejecuta estos comandos (reemplaza TU-USUARIO):
echo.
echo    git remote add origin https://github.com/TU-USUARIO/construtech-app.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Ve a Netlify y conecta tu repositorio:
echo    https://app.netlify.com
echo.
echo ========================================
echo.
echo Presiona cualquier tecla para abrir la guia completa...
pause >nul

start "" "C:\Users\rass_\.gemini\antigravity\brain\1247ca70-2378-4cba-baba-31933f42efec\guia_netlify.md"
