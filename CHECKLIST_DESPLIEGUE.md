# ✅ CONSTRUTECH - Lista de Verificación para Despliegue

## 📋 Antes de Empezar

Marca cada item cuando lo completes:

- [ ] Tengo Node.js instalado
- [ ] Tengo Git instalado
- [ ] La app funciona localmente (`Iniciar_CONSTRUTECH.bat`)
- [ ] Tengo una cuenta de GitHub (o voy a crear una)
- [ ] Tengo una cuenta de Netlify/Vercel (o voy a crear una)

---

## 🚀 Pasos para Desplegar (Netlify)

### Paso 1: Preparar el Código
- [ ] Ejecutar `Desplegar_Netlify.bat`
- [ ] Esperar a que termine el build
- [ ] Verificar que no haya errores

### Paso 2: Crear Repositorio en GitHub
- [ ] Ir a https://github.com/new
- [ ] Nombre: `construtech-app` (o el que prefieras)
- [ ] Seleccionar "Private" si quieres que sea privado
- [ ] **NO** marcar "Add a README file"
- [ ] Clic en "Create repository"

### Paso 3: Subir el Código
- [ ] Copiar los comandos que GitHub te muestra
- [ ] Abrir PowerShell en la carpeta del proyecto
- [ ] Pegar y ejecutar los comandos:
  ```powershell
  git remote add origin https://github.com/TU-USUARIO/construtech-app.git
  git branch -M main
  git push -u origin main
  ```

### Paso 4: Conectar con Netlify
- [ ] Ir a https://app.netlify.com
- [ ] Clic en "Add new site" → "Import an existing project"
- [ ] Seleccionar "GitHub"
- [ ] Autorizar Netlify
- [ ] Buscar y seleccionar tu repositorio `construtech-app`
- [ ] Verificar configuración:
  - Build command: `npm run build`
  - Publish directory: `dist`
- [ ] Clic en "Deploy site"

### Paso 5: Esperar el Despliegue
- [ ] Esperar 2-3 minutos
- [ ] Verificar que el despliegue sea exitoso (verde)
- [ ] Copiar la URL de tu app

### Paso 6: Probar la App
- [ ] Abrir la URL en tu navegador
- [ ] Verificar que la app cargue correctamente
- [ ] Probar agregar un trabajador/equipo
- [ ] Verificar que los datos se guarden

### Paso 7: Instalar como App (Opcional)
- [ ] En PC: Clic en el ícono de "Instalar" en la barra de direcciones
- [ ] En celular: "Agregar a pantalla de inicio"

---

## 🎉 ¡Listo!

Tu app ahora está en línea y funciona **sin necesidad de Antigravity**.

### URLs Importantes

- **Tu App:** `https://_______________________.netlify.app`
- **Panel de Netlify:** https://app.netlify.com
- **Repositorio GitHub:** `https://github.com/____________/construtech-app`

---

## 🔄 Para Actualizar la App en el Futuro

Cuando hagas cambios en el código:

1. Abrir PowerShell en la carpeta del proyecto
2. Ejecutar:
   ```powershell
   git add .
   git commit -m "Descripción de los cambios"
   git push
   ```
3. Netlify actualizará automáticamente tu app en 1-2 minutos

---

## 🆘 Problemas Comunes

### "git: command not found"
- **Solución:** Instala Git desde https://git-scm.com/downloads

### "npm: command not found"
- **Solución:** Instala Node.js desde https://nodejs.org

### El build falla
- **Solución:** Ejecuta `npm install` y luego intenta de nuevo

### No puedo hacer push a GitHub
- **Solución:** Verifica que hayas copiado correctamente la URL del repositorio

### La app no carga en Netlify
- **Solución:** Verifica que la carpeta de publicación sea `dist`

---

## 💡 Consejos

- 📸 Toma capturas de pantalla de cada paso si es tu primera vez
- 📝 Guarda la URL de tu app en un lugar seguro
- 🔄 Haz commits frecuentes con mensajes descriptivos
- 💾 Exporta tus datos a Excel regularmente

---

## 📞 Recursos Adicionales

- **Guía Completa:** `GUIA_DESPLIEGUE.md`
- **Opciones de Uso:** `OPCIONES_USO.md`
- **Manual de Usuario:** `README_ES.md`
- **Documentación Netlify:** https://docs.netlify.com

---

**¡Éxito con tu despliegue! 🚀**

Fecha de despliegue: _______________
