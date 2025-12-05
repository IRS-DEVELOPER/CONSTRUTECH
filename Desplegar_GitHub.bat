@echo off
chcp 65001 >nul
echo ========================================
echo   📦 CONSTRUTECH - GitHub Pages GRATIS
echo ========================================
echo.
echo 💰 GITHUB PAGES ES 100%% GRATIS
echo    - NO pide tarjeta de crédito
echo    - Sitios ilimitados
echo    - Muy confiable
echo.

cd /d "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

echo ✅ Perfecto para proyectos personales
echo.
pause

echo.
echo ========================================
echo  Paso 1: Instalando gh-pages
echo ========================================
echo.

echo 📥 Instalando dependencia gh-pages...
call npm install --save-dev gh-pages

if errorlevel 1 (
    echo.
    echo ❌ Error al instalar gh-pages
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ gh-pages instalado
echo.

echo ========================================
echo  Paso 2: Configurando proyecto
echo ========================================
echo.

echo 🔧 Actualizando configuración...
echo.

REM Crear archivo temporal con la configuración de Vite
echo import { defineConfig } from 'vite' > vite.config.ts.tmp
echo import react from '@vitejs/plugin-react' >> vite.config.ts.tmp
echo. >> vite.config.ts.tmp
echo export default defineConfig({ >> vite.config.ts.tmp
echo   plugins: [react()], >> vite.config.ts.tmp
echo   base: '/construtech-app/' >> vite.config.ts.tmp
echo }) >> vite.config.ts.tmp

move /y vite.config.ts.tmp vite.config.ts >nul

echo ✅ Configuración actualizada
echo.

echo ========================================
echo  Paso 3: Construyendo aplicación
echo ========================================
echo.

echo 🔨 Construyendo CONSTRUTECH...
call npm run build

if errorlevel 1 (
    echo.
    echo ❌ Error al construir
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Construcción exitosa!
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
echo    - Nombre: construtech-app
echo    - Público (GitHub Pages requiere repo público para plan gratis)
echo    - NO marques "Add a README file"
echo.
echo 2️⃣  Ejecutar estos comandos en PowerShell:
echo.
echo    git init
echo    git add .
echo    git commit -m "Initial commit"
echo    git remote add origin https://github.com/TU-USUARIO/construtech-app.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo    (Reemplaza TU-USUARIO con tu usuario de GitHub)
echo.
echo 3️⃣  Desplegar a GitHub Pages:
echo.
echo    npm run deploy
echo.
echo    (Necesitarás agregar el script "deploy" a package.json primero)
echo.
echo 4️⃣  Activar GitHub Pages:
echo    - Ve a tu repositorio en GitHub
echo    - Settings → Pages
echo    - Source: rama "gh-pages"
echo    - Save
echo.
echo 5️⃣  Tu app estará en:
echo    https://TU-USUARIO.github.io/construtech-app
echo.
echo ========================================
echo.
echo 💡 NOTA: GitHub Pages requiere repositorio PÚBLICO
echo    para el plan gratuito.
echo.
echo 📖 Para instrucciones detalladas, abre:
echo    DESPLIEGUE_GRATIS.md
echo.
echo ========================================
echo.
pause

set /p ABRIR_GUIA="¿Abrir la guía completa? (S/N): "
if /i "%ABRIR_GUIA%"=="S" (
    start "" "DESPLIEGUE_GRATIS.md"
)
