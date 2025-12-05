# 🚀 Guía de Despliegue - CONSTRUTECH

Esta guía te ayudará a hacer que CONSTRUTECH funcione de forma independiente, sin necesidad de tener Antigravity abierto.

## 📋 Opciones de Despliegue

Tienes **3 opciones** para desplegar tu aplicación:

1. **Netlify** (Recomendado) - Gratis, fácil, con dominio incluido
2. **Vercel** - Alternativa similar a Netlify
3. **GitHub Pages** - Hosting gratuito de GitHub

---

## ✅ Opción 1: Netlify (RECOMENDADO)

### Ventajas
- ✅ **100% Gratis**
- ✅ Dominio HTTPS automático (`tu-app.netlify.app`)
- ✅ Actualizaciones automáticas desde GitHub
- ✅ Muy fácil de configurar

### Pasos

#### 1️⃣ Crear cuenta en Netlify
1. Ve a [https://www.netlify.com](https://www.netlify.com)
2. Haz clic en **"Sign up"**
3. Regístrate con tu cuenta de GitHub (recomendado)

#### 2️⃣ Crear repositorio en GitHub
1. Ve a [https://github.com/new](https://github.com/new)
2. Nombre del repositorio: `construtech-app` (o el que prefieras)
3. Selecciona **"Private"** si quieres que sea privado
4. **NO** marques "Add a README file"
5. Haz clic en **"Create repository"**

#### 3️⃣ Subir tu código a GitHub

Abre PowerShell en la carpeta del proyecto y ejecuta:

```powershell
# Navega a la carpeta del proyecto
cd "c:\Users\rass_\.gemini\antigravity\scratch\construction_admin_app"

# Inicializa Git (si no está inicializado)
git init

# Agrega todos los archivos
git add .

# Crea el primer commit
git commit -m "Initial commit - CONSTRUTECH app"

# Conecta con tu repositorio de GitHub (REEMPLAZA con tu usuario)
git remote add origin https://github.com/TU-USUARIO/construtech-app.git

# Renombra la rama a main
git branch -M main

# Sube el código
git push -u origin main
```

> **Nota:** Reemplaza `TU-USUARIO` con tu nombre de usuario de GitHub

#### 4️⃣ Conectar Netlify con GitHub

1. En Netlify, haz clic en **"Add new site"** → **"Import an existing project"**
2. Selecciona **"GitHub"**
3. Autoriza a Netlify para acceder a tus repositorios
4. Busca y selecciona `construtech-app`
5. Configuración de build:
   - **Build command:** `npm run build`
   - **Publish directory:** `dist`
6. Haz clic en **"Deploy site"**

#### 5️⃣ ¡Listo! 🎉

En 2-3 minutos tu app estará lista en:
```
https://tu-sitio-random.netlify.app
```

Puedes cambiar el nombre del sitio en:
**Site settings** → **Change site name**

---

## 🔄 Opción 2: Vercel

### Ventajas
- ✅ **100% Gratis**
- ✅ Muy rápido
- ✅ Excelente para aplicaciones React

### Pasos

#### 1️⃣ Crear cuenta en Vercel
1. Ve a [https://vercel.com](https://vercel.com)
2. Haz clic en **"Sign Up"**
3. Regístrate con GitHub

#### 2️⃣ Subir código a GitHub
Sigue los pasos del **punto 3️⃣ de Netlify** (arriba)

#### 3️⃣ Importar proyecto en Vercel
1. En Vercel, haz clic en **"Add New..."** → **"Project"**
2. Selecciona tu repositorio `construtech-app`
3. Vercel detectará automáticamente la configuración
4. Haz clic en **"Deploy"**

#### 4️⃣ ¡Listo! 🎉
Tu app estará en:
```
https://construtech-app.vercel.app
```

---

## 📦 Opción 3: GitHub Pages

### Ventajas
- ✅ **100% Gratis**
- ✅ Integrado con GitHub
- ✅ No requiere servicios externos

### Pasos

#### 1️⃣ Instalar gh-pages
```powershell
npm install --save-dev gh-pages
```

#### 2️⃣ Actualizar package.json

Agrega estas líneas a tu `package.json`:

```json
{
  "homepage": "https://TU-USUARIO.github.io/construtech-app",
  "scripts": {
    "predeploy": "npm run build",
    "deploy": "gh-pages -d dist"
  }
}
```

> **Nota:** Reemplaza `TU-USUARIO` con tu usuario de GitHub

#### 3️⃣ Actualizar vite.config.ts

```typescript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  base: '/construtech-app/' // Nombre de tu repositorio
})
```

#### 4️⃣ Subir a GitHub
Sigue los pasos del **punto 3️⃣ de Netlify**

#### 5️⃣ Desplegar
```powershell
npm run deploy
```

#### 6️⃣ Activar GitHub Pages
1. Ve a tu repositorio en GitHub
2. **Settings** → **Pages**
3. En **Source**, selecciona la rama `gh-pages`
4. Haz clic en **Save**

Tu app estará en:
```
https://TU-USUARIO.github.io/construtech-app
```

---

## 📱 Instalar como App en tu Dispositivo

Una vez desplegada, puedes instalarla como una app nativa:

### En PC (Chrome/Edge)
1. Abre tu app desplegada
2. En la barra de direcciones, haz clic en el ícono de **"Instalar"** (➕)
3. Confirma la instalación
4. ¡Ahora tienes CONSTRUTECH como una app de escritorio!

### En Android
1. Abre tu app en Chrome
2. Toca el menú (⋮) → **"Agregar a pantalla de inicio"**
3. Confirma
4. ¡La app aparecerá en tu pantalla de inicio!

### En iOS (iPhone/iPad)
1. Abre tu app en Safari
2. Toca el botón de compartir (□↑)
3. Selecciona **"Agregar a pantalla de inicio"**
4. Confirma
5. ¡La app aparecerá en tu pantalla de inicio!

---

## 🔄 Actualizar la Aplicación

Cuando hagas cambios en el código:

### Si usas Netlify o Vercel:
```powershell
git add .
git commit -m "Descripción de los cambios"
git push
```
¡La app se actualizará automáticamente en 1-2 minutos!

### Si usas GitHub Pages:
```powershell
git add .
git commit -m "Descripción de los cambios"
git push
npm run deploy
```

---

## 🌐 Acceder desde Cualquier Dispositivo

Una vez desplegada, puedes acceder a tu app desde:
- ✅ Tu PC
- ✅ Tu celular
- ✅ Tu tablet
- ✅ Cualquier dispositivo con internet
- ✅ Desde cualquier lugar del mundo

**Solo necesitas el enlace de tu app:**
- Netlify: `https://tu-app.netlify.app`
- Vercel: `https://tu-app.vercel.app`
- GitHub Pages: `https://tu-usuario.github.io/construtech-app`

---

## 🔒 Datos y Privacidad

> **IMPORTANTE:** Los datos se guardan **localmente en cada dispositivo**.

Esto significa:
- ✅ Los datos en tu PC son independientes de los datos en tu celular
- ✅ Nadie más puede ver tus datos
- ✅ No se sincronizan entre dispositivos (por diseño)

Si necesitas sincronización entre dispositivos, necesitarías configurar Firebase (más complejo).

---

## 🆘 Solución de Problemas

### "git: command not found"
Instala Git desde: [https://git-scm.com/downloads](https://git-scm.com/downloads)

### "npm: command not found"
Instala Node.js desde: [https://nodejs.org](https://nodejs.org)

### La app no carga después del despliegue
1. Verifica que el build se completó sin errores
2. Revisa los logs en Netlify/Vercel
3. Asegúrate de que la carpeta de publicación sea `dist`

### Los datos no se guardan
1. No uses modo incógnito
2. Asegúrate de que las cookies estén habilitadas
3. Usa HTTPS (automático en Netlify/Vercel)

---

## 💡 Recomendación Final

**Te recomiendo usar Netlify** porque:
- ✅ Es el más fácil de configurar
- ✅ Actualizaciones automáticas
- ✅ Dominio HTTPS gratis
- ✅ Excelente para PWAs
- ✅ No requiere configuración adicional

---

## 📞 ¿Necesitas Ayuda?

Si tienes problemas con el despliegue:
1. Revisa los mensajes de error
2. Consulta la documentación oficial:
   - [Netlify Docs](https://docs.netlify.com)
   - [Vercel Docs](https://vercel.com/docs)
   - [GitHub Pages Docs](https://docs.github.com/pages)

---

**¡Éxito con tu despliegue! 🚀**
