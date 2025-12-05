# 🏗️ CONSTRUTECH - Sistema de Gestión de Construcción

Sistema completo de administración para proyectos de construcción. Gestiona personal, maquinaria y bitácora del sitio desde cualquier dispositivo.

## 🚀 Inicio Rápido

### Para Desarrollo Local

#### Opción 1: Script de Inicio (Recomendado)
Haz doble clic en `Iniciar_CONSTRUTECH.bat` y la aplicación se abrirá automáticamente.

#### Opción 2: Manual
```bash
npm run dev
```
Luego abre tu navegador en: http://localhost:5173/

### 🌐 Para Usar Sin Antigravity (Despliegue GRATIS en Internet)

¿Quieres que la app funcione sin tener Antigravity abierto? **¡Despliégala GRATIS en internet!**

#### 🥇 Opción 1: Vercel (RECOMENDADO - 100% GRATIS)
- ✅ **NO pide tarjeta de crédito**
- ✅ Más fácil y rápido
- ✅ Script automatizado

```
1. Doble clic en: Desplegar_Vercel.bat
2. Sigue las instrucciones
3. ¡Listo en 5 minutos!
```

📖 **Guía Simple:** Abre `VERCEL_SIMPLE.md` para instrucciones paso a paso.

#### 🥈 Opción 2: GitHub Pages (100% GRATIS)
1. Haz doble clic en `Desplegar_GitHub.bat`
2. Sigue las instrucciones
3. ¡Tu app estará en línea!

#### 🥉 Opción 3: Netlify (GRATIS pero puede pedir tarjeta)
1. Haz doble clic en `Desplegar_Netlify.bat`
2. Sigue las instrucciones
3. **Nota:** Si te pide tarjeta, usa Vercel en su lugar

📖 **Todas las Opciones:** Abre `RESUMEN_GRATIS.md` para comparar todas las opciones gratuitas.


## ✨ Características

- ✅ **Dashboard Interactivo**: Visualiza estadísticas en tiempo real
- ✅ **Gestión de Personal**: Control de trabajadores y asistencia
- ✅ **Control de Maquinaria**: Inventario y mantenimiento de equipos
- ✅ **Bitácora Digital**: Registro diario de actividades del sitio
- ✅ **Exportación a Excel**: Genera reportes profesionales
- ✅ **100% Responsive**: Funciona en celulares, tablets y PC
- ✅ **Datos Locales**: Toda la información se guarda en tu navegador

## 📱 Dispositivos Compatibles

- 📱 **Celulares**: iOS y Android
- 📱 **Tablets**: iPad, Android tablets
- 💻 **PC**: Windows, Mac, Linux

## 🛠️ Tecnologías

- **React 19** - Framework de UI
- **TypeScript** - Tipado estático
- **Tailwind CSS 4** - Estilos responsive
- **Vite** - Build tool ultrarrápido
- **Dexie.js** - Base de datos local (IndexedDB)
- **Recharts** - Gráficos interactivos
- **XLSX** - Exportación a Excel

## 📖 Documentación

Consulta la [Guía de Usuario](file:///C:/Users/rass_/.gemini/antigravity/brain/1247ca70-2378-4cba-baba-31933f42efec/guia_usuario.md) para instrucciones detalladas.

## 🎯 Uso Básico

### Agregar un Trabajador
1. Ve a **Mano de Obra**
2. Clic en **Nuevo Trabajador**
3. Completa el formulario
4. Guarda

### Registrar Asistencia
1. Ve a **Mano de Obra**
2. Clic en **Registrar Asistencia**
3. Selecciona fecha y trabajador
4. Ingresa horas trabajadas
5. Guarda

### Crear Entrada en Bitácora
1. Ve a **Bitácora**
2. Clic en **Nueva Entrada**
3. Completa fecha, ubicación y descripción
4. Guarda

## 📊 Exportar Datos

Cada sección tiene un botón **"Exportar a Excel"** que genera un archivo con todos los datos.

## 🔒 Seguridad

- Los datos se guardan localmente en tu navegador
- No se envía información a servidores externos
- Haz respaldos regulares exportando a Excel

## 🆘 Solución de Problemas

### La app no carga
```bash
# Verifica que el servidor esté corriendo
npm run dev
```

### No veo mis datos
- No uses modo incógnito
- Usa siempre el mismo navegador
- No borres los datos del navegador

## 📞 Acceso desde Otros Dispositivos

Para acceder desde tu celular en la misma red WiFi:

1. Encuentra tu IP local:
```powershell
ipconfig
```

2. En tu celular, abre:
```
http://[TU-IP]:5173
```

## 🏗️ Estructura del Proyecto

```
construction_admin_app/
├── src/
│   ├── components/     # Componentes React
│   ├── pages/          # Páginas principales
│   ├── db/             # Base de datos (Dexie)
│   └── lib/            # Utilidades
├── public/             # Archivos estáticos
└── Iniciar_CONSTRUTECH.bat  # Script de inicio rápido
```

## 💡 Consejos

- 📅 Registra la asistencia diariamente
- 📝 Actualiza la bitácora al final del día
- 💾 Exporta reportes semanalmente
- 🔧 Mantén actualizado el estado de la maquinaria

## 🎓 Recursos

- [Guía de Usuario Completa](file:///C:/Users/rass_/.gemini/antigravity/brain/1247ca70-2378-4cba-baba-31933f42efec/guia_usuario.md)
- [Verificación Responsive](file:///C:/Users/rass_/.gemini/antigravity/brain/1247ca70-2378-4cba-baba-31933f42efec/responsive_verification.md)

## 📄 Licencia

Este proyecto es de uso privado.

---

**¿Necesitas ayuda?** Consulta la guía de usuario o revisa la sección de solución de problemas.
