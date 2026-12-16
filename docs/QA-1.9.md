# QA 1.9 — resultados
- PASS: diez migraciones, integridad y claves foráneas SQLite.
- PASS: cancelación y dos avisos; aceptación sin débito; rechazo por saldo insuficiente; retención; rechazo de segunda venta; liquidación neta 95% y estado vendido.
- PASS: transpilación sintáctica de tres archivos TS/TSX (no comprobación de tipos).
- BLOQUEADO: npm install --offline, ENOTCACHED; dependencias no disponibles. No se ejecutó Vite, Wrangler ni pruebas HTTP o navegador.
- PENDIENTE: validación integral de los demás módulos, contrato OpenAPI completo y despliegue.

Ejecutar `npm run test:sql` con Python instalado. En Windows, instalar dependencias con `npm install`, ejecutar `npm run build`, `npm run db:local` y `npm run worker` antes de probar los tres roles.
