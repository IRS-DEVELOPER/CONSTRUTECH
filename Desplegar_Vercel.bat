@echo off
chcp 65001 >nul
echo ========================================
echo   ⚡ CONSTRUTECH - Despliegue GRATIS
echo ========================================
echo.
echo 💰 VERCEL ES 100%% GRATIS
echo    - NO pide tarjeta de crédito
echo    - Proyectos ilimitados
echo    - 100 GB de ancho de banda/mes
echo.

cd /d "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

echo ✅ Este es el método MÁS FÁCIL para desplegar
echo.
pause

echo.
echo ========================================
echo  Paso 1: Verificando Vercel CLI
echo ========================================
echo.

vercel --version >nul 2>&1
if errorlevel 1 (
    echo ℹ️  Vercel CLI no está instalado
    echo.
    echo 📥 Instalando Vercel CLI (gratis)...
    echo    (Esto puede tomar 1-2 minutos)
    echo.
    call npm install -g vercel
    
    if errorlevel 1 (
        echo.
        echo ❌ Error al instalar Vercel CLI
        echo.
        echo 💡 Posibles soluciones:
        echo    1. Cierra y abre PowerShell como Administrador
        echo    2. Ejecuta: npm install -g vercel
        echo    3. Intenta de nuevo
        echo.
        pause
        exit /b 1
    )
    
    echo.
    echo ✅ Vercel CLI instalado correctamente
) else (
    echo ✅ Vercel CLI ya está instalado
)

echo.
echo ========================================
echo  Paso 2: Construyendo aplicación
echo ========================================
echo.

echo 🔨 Construyendo CONSTRUTECH...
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
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Construcción exitosa!
echo.

echo ========================================
echo  Paso 3: Desplegando en Vercel
echo ========================================
echo.

echo 🚀 Iniciando despliegue GRATIS...
echo.
echo ⚠️  IMPORTANTE - Primera vez:
echo    1. Se abrirá tu navegador
echo    2. Haz clic en "Continue with GitHub" (gratis)
echo    3. Autoriza Vercel (NO te pedirá tarjeta)
echo    4. Vuelve a esta ventana
echo.
echo    Responde las preguntas:
echo    - Set up and deploy? Y (Enter)
echo    - Which scope? (tu usuario, Enter)
echo    - Link to existing project? N (Enter)
echo    - Project name? (Enter para usar el nombre por defecto)
echo    - In which directory? ./ (Enter)
echo    - Override settings? N (Enter)
echo.
pause

echo.
echo 🚀 Desplegando...
echo.

vercel --prod

if errorlevel 1 (
    echo.
    echo ❌ Error en el despliegue
    echo.
    echo 💡 Si es tu primera vez:
    echo    1. Asegúrate de haber autorizado Vercel en el navegador
    echo    2. Intenta ejecutar este script nuevamente
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo  ✅ ¡DESPLIEGUE EXITOSO!
echo ========================================
echo.
echo 🎉 Tu aplicación está EN LÍNEA y es 100%% GRATIS!
echo.
echo 📱 Ahora puedes:
echo    ✅ Acceder desde cualquier dispositivo
echo    ✅ Instalarla como app en tu celular
echo    ✅ Usarla SIN tener Antigravity abierto
echo    ✅ Compartir el enlace con tu equipo
echo.
echo 💡 Para actualizar la app en el futuro:
echo    1. Haz cambios en el código
echo    2. Ejecuta este script nuevamente
echo    3. ¡Listo! Se actualizará automáticamente
echo.
echo 🆓 Recuerda: Vercel es GRATIS
echo    - No te cobrará nada
echo    - No necesitas tarjeta
echo    - Proyectos ilimitados
echo.
echo ========================================
echo.
pause

