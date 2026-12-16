# Studio Premium 3.5
Base: ZIP 3.4 Premium Experience. Alcance visual exclusivamente.
- Portada comercial de dos bloques, navegación y catálogo reorganizados.
- Formularios de perfil y publicación en dos columnas en escritorio; paneles de operaciones, recuperación y notificaciones diferenciados.
- Consola administrativa compacta con preferencia de apariencia compartida.
- Nueva hoja studio35.css, importada después de premium34.css. Cambios de presentación en main.tsx y Admin.tsx; se reutilizan las acciones existentes.
- Backend, migraciones, configuración Cloudflare y dependencias sin cambios.
- Validación: 13 migraciones y pruebas SQL comerciales correctas; transpileModule de cuatro TSX sin diagnósticos. Build no ejecutado con éxito: Vite no instalado. No se realizaron pruebas de navegador, accesibilidad, integración ni despliegue. No se garantiza ausencia de regresiones visuales.
- Mensajería sigue vinculada a operaciones; no se crea un centro global ni nuevas capacidades.
- Ejecutar npm install, npm run db:local, npm run build, npm run worker. Para edición en vivo, npm run dev en otra terminal.
