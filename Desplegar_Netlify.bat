@echo off
chcp 65001 >nul
echo ========================================
echo   🚀 CONSTRUTECH - Despliegue Netlify
echo ========================================
echo.

cd /d "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

echo 📋 Este script te ayudará a desplegar CONSTRUTECH en Netlify
echo.
echo ✅ Pasos que realizaremos:
echo    1. Verificar Git
echo    2. Construir la aplicación
echo    3. Preparar para GitHub
echo.
echo ⚠️  IMPORTANTE: Necesitarás una cuenta de GitHub
echo    Si no tienes una, créala en: https://github.com/signup
echo.
pause

echo.
echo ========================================
echo  Paso 1: Verificando Git
echo ========================================
echo.

git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git no está instalado
    echo.
    echo 📥 Descarga Git desde: https://git-scm.com/downloads
    echo.
    echo Después de instalar Git, ejecuta este script nuevamente.
    echo.
    pause
    exit /b 1
)

echo ✅ Git está instalado
echo.

echo ========================================
echo  Paso 2: Construyendo aplicación
echo ========================================
echo.

echo 🔨 Construyendo CONSTRUTECH para producción...
echo    (Esto puede tomar 1-2 minutos)
echo.

call npm run build

if errorlevel 1 (
    echo.
    echo ❌ Error al construir la aplicación
    echo.
    echo 💡 Posibles soluciones:
    echo    1. Ejecuta: npm install
    echo    2. Revisa los errores arriba
    echo    3. Asegúrate de tener Node.js instalado
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Construcción exitosa!
echo.

echo ========================================
echo  Paso 3: Preparando Git
echo ========================================
echo.

REM Verificar si ya existe un repositorio Git
if exist ".git" (
    echo ℹ️  Git ya está inicializado
) else (
    echo 🔧 Inicializando Git...
    git init
    echo ✅ Git inicializado
)

echo.
echo 📦 Agregando archivos...
git add .

echo.
echo 💾 Creando commit...
git commit -m "Deploy: CONSTRUTECH app ready for production" 2>nul
if errorlevel 1 (
    echo ℹ️  No hay cambios nuevos para commit
) else (
    echo ✅ Commit creado
)

echo.
echo ========================================
echo  🎯 SIGUIENTE PASO: Subir a GitHub
echo ========================================
echo.
echo 📝 Ahora necesitas:
echo.
echo 1️⃣  Crear un repositorio en GitHub:
echo    👉 https://github.com/new
echo.
echo    - Nombre sugerido: construtech-app
echo    - Puede ser privado o público
echo    - NO marques "Add a README file"
echo.
echo 2️⃣  Después de crear el repositorio, GitHub te mostrará comandos.
echo    Copia y pega ESTOS comandos en PowerShell:
echo.
echo    git remote add origin https://github.com/TU-USUARIO/construtech-app.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3️⃣  Luego ve a Netlify:
echo    👉 https://app.netlify.com
echo.
echo    - Haz clic en "Add new site" → "Import an existing project"
echo    - Conecta con GitHub
echo    - Selecciona tu repositorio "construtech-app"
echo    - Build command: npm run build
echo    - Publish directory: dist
echo    - Haz clic en "Deploy site"
echo.
echo 4️⃣  ¡Listo! En 2-3 minutos tu app estará en línea 🎉
echo.
echo ========================================
echo.
echo 💡 ¿Quieres ver la guía completa?
echo    Abre: GUIA_DESPLIEGUE.md
echo.
echo ========================================
echo.
pause

REM Preguntar si quiere abrir la guía
echo.
set /p ABRIR_GUIA="¿Abrir la guía de despliegue? (S/N): "
if /i "%ABRIR_GUIA%"=="S" (
    start "" "GUIA_DESPLIEGUE.md"
)

echo.
echo ✅ Preparación completada
echo.
echo 📋 Recuerda:
echo    1. Crear repositorio en GitHub
echo    2. Subir el código con los comandos de GitHub
echo    3. Conectar con Netlify
echo.
pause
