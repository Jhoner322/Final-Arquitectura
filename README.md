# UniMarket 4.0 — entrega académica
Prototipo acumulativo de comercio universitario UNSCH. Pagos y verificación académica simulados. No apto para dinero real ni datos personales reales.

## Instalación local (Windows PowerShell)
Requisitos: Node.js 22, npm, Python 3 para pruebas SQL. Abrir esta carpeta (la que contiene package.json).

```powershell
npm install
npm run build
npm run db:local
npm run worker
```
En otra terminal, ejecutar una sola vez sobre una base nueva:
```powershell
powershell -ExecutionPolicy Bypass -File .\crear-cuentas.ps1
```
Abrir http://localhost:8787. Cuentas: admin@demo.invalid, estudiante1@demo.invalid y estudiante2@demo.invalid. Contraseña local: UniMarket2026!. No reutilizar fuera de local. Si ya existen cuentas, no repetir la semilla; usar la base existente o una nueva carpeta aislada. Si Wrangler rechaza el ID provisional, crear D1 y sustituirlo como indica docs/DESPLIEGUE.md.

## Validación
`npm run test:sql` ejecuta pruebas SQLite aisladas. `npm run build` requiere dependencias. Consultar docs/QA-1.9.md y docs/ACEPTACION-2.0.md. No se certifica funcionamiento HTTP ni visual hasta ejecutar las pruebas manuales.

## Documentación
- specs/: constitución, requisitos, plan, tareas, modelo de datos e inventario OpenAPI.
- docs/diagramas/: diagramas Mermaid.
- docs/DESPLIEGUE.md: configuración Cloudflare.
- docs/HISTORIAL.md: historial de versiones (incluye limitaciones históricas).

El QR personal incluido es exclusivamente local; no desplegarlo públicamente. No se ha confirmado acceso a una API institucional UNSCH ni a pasarelas reales.
