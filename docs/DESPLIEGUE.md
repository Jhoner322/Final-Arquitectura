# Despliegue Cloudflare — entorno académico
1. Instalar dependencias y ejecutar `npm run build`.
2. `npx wrangler login` y `npx wrangler d1 create unimarket-db`. Copiar el ID real en wrangler.jsonc.
3. Eliminar el QR personal de public/ y sustituirlo por una referencia no pagable antes de reconstruir. No publicar .dev.vars ni credenciales demo.
4. `npm run db:remote` aplica las migraciones a la base remota seleccionada. Verificar cuenta y base antes de ejecutar.
5. `npm run deploy`. Comprobar /api/health y el catálogo. Por defecto DEMO_MODE=false: no permite alta administrativa demo ni operaciones financieras simuladas. Para una demostración remota funcional se requiere un entorno aislado con control de acceso, credenciales nuevas, dominio demo.invalid y ADMIN_SETUP_KEY como secreto de Wrangler; no habilitar demo en una aplicación pública.
6. No hay integración institucional ni bancaria real. No se ha ejecutado el despliegue. Verificar límites del plan gratuito en la cuenta.
