# UniMarket 1.0 RC1 — prototipo académico
Prototipo académico. No usar datos reales ni dinero real. Conserva specs, diagramas y migración previa. El dominio institucional y la API UNSCH no han sido confirmados. La verificación demo es una aprobación administrativa simulada, no prueba de correo ni matrícula.

## Ejecución local
Node 22 recomendado. `npm install`, `npm run build`, `npm run db:local`. Si Wrangler exige un identificador válido, crear D1 con `npx wrangler d1 create unimarket-db` y copiar el database_id en wrangler.jsonc. Crear `.dev.vars` (no versionar) con DEMO_MODE=true, INSTITUTION_DOMAIN=demo.invalid y ADMIN_SETUP_KEY=una clave larga aleatoria. Ejecutar `npm run worker`. Abrir http://localhost:8787.

Crear administrador una sola vez desde otra terminal (ejemplo local, reemplazar clave y contraseña):

```bash
curl -X POST http://localhost:8787/api/demo/setup-admin -H 'Content-Type: application/json' -H 'X-Setup-Key: TU_CLAVE' -d '{"email":"admin@demo.invalid","password":"TU_PASSWORD_LARGO"}'
```

Registrar estudiante con correo @demo.invalid, iniciar sesión como administrador y aprobarlo, luego iniciar sesión como estudiante y publicar. El catálogo es público. Las publicaciones se ocultan, no se eliminan físicamente. Las imágenes usan HTTPS externo.

## Pendiente
Instalación de dependencias, compilación y pruebas integradas en entorno real; verificación de correo y matrícula real, recuperación de contraseña, categorías, transacciones, billetera, QR/PIN, tutorías, chat, disputas, reseñas y despliegue. No exponer modo demo a producción. Faltan controles de abuso, revisión de seguridad y pruebas de concurrencia. Los contratos SDD representan el alcance final, no todos los endpoints están implementados.

### v0.3 — avance de fase 2
Rediseño del catálogo y pantalla de billetera; consulta de saldos y recarga simulada para estudiantes verificados. No se han implementado todavía retenciones, retiros, QR, disputas ni tutorías. La recarga es un crédito de demostración, no un asiento financiero de producción. Compilación y pruebas de integración pendientes.

### v0.4 — rediseño editorial
Nueva portada, categorías, búsqueda, tema claro/oscuro y detalle de publicaciones. Conserva API y SQL anteriores. No incorpora todavía transacciones protegidas. Compilación y revisión visual pendientes.

## v0.5 — ventas protegidas (parcial)
Aplicar también migración 0002 con npm run db:local. Dos estudiantes verificados en modo demo: comprador recarga y solicita venta, vendedor acepta (retención atómica), comprador genera código al recibir y vendedor confirma. Comisión registrada en la transacción; ganancia pendiente. No hay retiros, QR, liberación automática, disputas, alquileres ni trueques funcionales aún. Prueba local SQLite de saldo insuficiente y liquidación correcta realizada; compilación y D1 remoto pendientes.

## v0.6
Alquiler exclusivo por producto (una reserva activa), precio por día y garantía reembolsable. Trueque con diferencia opcional pagada por solicitante. Recuperación de contraseña: administrador genera código temporal de 15 minutos y lo comunica tras comprobar identidad por un canal privado; estudiante usa enlace de recuperación en login. No hay envío de correo. Ejecutar migraciones locales antes de iniciar `npm run worker` y `npm run dev` en terminales separadas. Pendientes: evidencias, penalizaciones, QR, disputas, retiros, liberación automática, tutorías y trueque con confirmación bilateral independiente. No usar con dinero real.

### v0.7 — Tutorías
Publica un servicio con precio por participante; en Mis publicaciones añade horarios (1 cupo individual, hasta 50 grupal). Otro estudiante solicita una reserva desde el detalle. El tutor acepta en Operaciones, reteniendo el saldo y ocupando el cupo. El enlace virtual solo se muestra a las partes de una reserva aceptada. Al finalizar la clase, el estudiante comparte el código de confirmación con el tutor. Comisión 5%. No hay envío real de correos ni dinero real. Los retiros, cancelaciones, disputas y pruebas integrales siguen pendientes.

### v0.8
Mensajes privados, reseñas por operación completada, apertura de disputas con bloqueo de confirmación, notificaciones por API y retiro simulado de ganancias maduras. La maduración se ejecuta al abrir la billetera. No hay transferencia real. Pendientes: resolución de disputas, QR, interfaz de notificaciones y pruebas integrales.

### v0.9
Panel de avisos y resolución administrativa de disputas por devolución íntegra en demo. Aplicar migración 0005. No implementa resolución parcial, acuerdo bilateral, QR ni correo real. Para probar: abrir una disputa desde una operación con saldo retenido, iniciar sesión como administrador, justificar devolución y comprobar saldo y estado cancelado. No usar en producción.

## 1.0 RC1 — Preparación de demostración
En una base local nueva, configurar `.dev.vars` con DEMO_MODE=true, INSTITUTION_DOMAIN=demo.invalid y ADMIN_SETUP_KEY con un secreto largo. Ejecutar npm install, npm run build, npm run db:local y npm run worker. En otra terminal PowerShell definir `$env:ADMIN_SETUP_KEY='la misma clave'` y ejecutar `npm run demo`. El script crea un administrador y dos estudiantes aprobados, con cuatro publicaciones. Solo ejecutar una vez en base nueva. Guarda la contraseña que imprime. El script no fue probado contra el Worker por falta de dependencias en caché. Si falla a mitad, usar registro manual o una base local nueva. No usar credenciales reales.

Pruebas realizadas en RC1: sintaxis de TS/TSX (sin comprobación de tipos), migraciones SQLite e integridad del ZIP. Instalación offline bloqueada por dependencias no disponibles. No se certifica compilación ni funcionamiento integral. QR, liberación automática, evidencias, correo real y resolución bilateral siguen pendientes.

### 1.3 Premium Marketplace
La portada pública incluye buscador, filtros y perfiles. El script demo incluye ocho publicaciones con URLs externas propuestas (no verificadas); usar base nueva para evitar duplicados. Los pagos siguen simulados por saldo. El checkout por etapas todavía está pendiente.

## Versión 1.5 incremental
Perfil propio, reseñas con autor, tema persistente, accesos de configuración y avisos de billetera. Los perfiles demo nuevos se crean en una base local nueva; no borrar datos existentes para actualizar. Validación sintáctica y SQL realizada; compilación Vite y pruebas integradas pendientes.

## 2.2
Revisión de experiencia y sincronización parcial ampliada de OpenAPI. Ver REVISION-2.2.md.

## 3.0 Royal Blue
Rediseño CSS y mejoras de catálogo; sin cambios de API o migraciones.


### 3.6 — Refinamiento visual
Corrección de contraste de accesos, panel de filtros, navegación adaptable, banner, autenticación y asistente. Sin cambios en API ni reglas de negocio. Validación visual pendiente.

## 3.7 — Acceso editorial
Rediseño visual de login y registro con fotografía remota HTTPS, campos con iconos, control accesible de visibilidad de contraseña y enlaces de acceso. Sin cambios de autenticación, Turnstile, API o datos. Validación visual y compilación pendientes.


### 3.9.3 — Página de producto
Vista interna independiente, favoritos existentes, publicaciones activas de la misma modalidad y características opcionales guardadas en descripción. Sin cambios de API ni esquema. Una imagen por publicación según modelo existente. Pruebas SQL y sintaxis superadas; navegador y build pendientes.


### 3.9.6 — Recarga desde pago
Acceso directo a billetera desde el pago pendiente y retorno a la misma operación; el saldo se consulta nuevamente al volver. Sin cambios de API ni reglas financieras.


### 3.9.7 — Encabezado persistente
El encabezado comercial permanece visible al desplazar la página mediante CSS sticky. Se conserva la navegación, el tema y las acciones existentes. Validación visual en navegador pendiente.
