# Plan técnico
React/Vite/Tailwind + Hono/TypeScript + Workers Static Assets + D1. Un despliegue principal, API REST mismo origen.
## Capas
HTTP/middleware → aplicación → dominio; repositorios D1 y adaptadores implementan interfaces del dominio. Strategy para modalidades, máquina de estados explícita, Repository y Adapter.
## Decisiones
- Sesiones persistidas o tokens firmados con expiración; secretos fuera del repositorio.
- Verificación UNSCH y correo mediante interfaces; modo demo separado de producción.
- Pagos simulados; sin custodiar dinero real. Libro contable con movimientos balanceados y claves idempotentes; D1 batch atómico y restricciones SQL.
- QR/PIN aleatorio, de un uso, expiración, límite de intentos y validación de participante/etapa.
- Imágenes públicas HTTPS por URL; evidencias privadas pequeñas en D1 con límite y autorización; no R2.
- Cron Trigger para revisar plazos; reevaluar estado y disputa atómicamente antes de liberar.
- Workers distribuye ejecución automáticamente; no equivale a Cloudflare Load Balancing. D1 puede ser cuello de botella. NGINX local opcional, no parte del despliegue cloud.
## Pruebas
Vitest: comisión, estados, plazos, permisos. Integración: concurrencia, doble confirmación, saldo insuficiente, disputa y reserva. k6: 30/150/300 usuarios virtuales progresivos en entorno autorizado, detener ante errores/cuotas; medir p95, errores y throughput. No son capacidades demostradas.
## Restricciones
Cuotas gratuitas por verificar antes de despliegue; integración universitaria y correo real pendientes. No afirmar cumplimiento de rendimiento sin medición.

## Incremento 1.5
Se reutiliza el endpoint público de vendedores y se une reviews con users para autor y foto. Tema en localStorage; notificaciones D1 existentes. Sin migración nueva.

## Commerce 1.6
Venta: requested → accepted → held → completed. Solo comprador paga después de aceptación; saldo demo previamente recargado, retención atómica por trigger. Chat privado existente habilitado tras aceptación. Propuesta de entrega con confirmación de contraparte; campos payment_method, delivery_place, delivery_at, delivery_proposer, delivery_confirmed. Pruebas de navegador pendientes. Otras modalidades conservan flujo anterior.

## v1.7 Trust
- Historial privado de billetera (200 movimientos), comprobante TXT simulado por movimiento, identificador de retiro y fecha/notificación de reseña. Corrección de confirmación QR/PIN. Validación integral pendiente.

## 1.8 Control Center
- GET /api/admin/control: solo administrador; fechas inclusivas, hasta 500 operaciones y eventos, 90 días con actividad; saldos actuales sin filtro temporal.
- Auditoría de consultas de ficha y generación de recuperación, sin guardar códigos secretos. Migración 0009 admin_audit.
- Exportación CSV filtrada, importes en céntimos. Pruebas de navegador y autorización pendientes.

QA 1.9: ejecutar scripts/check-sql.py y scripts/check-commerce.py en SQLite aislado antes de las pruebas HTTP. La cancelación utiliza actualización condicionada por participante y estado; el aviso se genera en el mismo cambio SQL.

## Cierre 2.0
Entrega académica acumulativa; consultar docs/ACEPTACION-2.0.md para requisitos pendientes y docs/DESPLIEGUE.md para configuración. Inventario OpenAPI sincronizado con rutas; esquemas completos y pruebas HTTP pendientes.


## Experiencia 2.1
2.1: estado React controlado para chat, consulta cada 5 segundos mientras abierto, navegación por ID de operación y estilos semánticos.


## Revisión 2.2
2.2: revisión incremental React/CSS, sin nuevas dependencias ni migraciones. Contratos JSON de avisos, chat y compra actualizados.


## Royal Blue 3.0
3.0: tokens CSS semánticos por tema, ajustes responsive y componentes existentes; sin cambios de API ni persistencia. Tipografía Inter si está instalada, con fallback del sistema.


## Royal Blue Premium 3.1
3.1: componentes SVG internos, favoritos en localStorage; sin cambios API ni D1.

## 3.2 — Workers AI
- Asistente autenticado, búsqueda sobre hasta 30 publicaciones activas recientes y redacción de borradores.
- Binding AI, modelo Llama 3.1 8B fast, máximo 250 tokens de salida; 5 intentos por cuenta y 40 globales por día UTC.
- Sin acceso a operaciones financieras; revisión humana de respuestas. Validar inferencia remota y cuota real antes de producción.

## 3.3 Seguridad
Turnstile con Siteverify y validación de hostname/acción; límites D1 por IP y usuario; configuración Free y pruebas pendientes de integración real. Ver docs/SEGURIDAD-3.3.md.


## 3.4 — Premium Experience
Capa visual compartida para catálogo, autenticación, perfil, operaciones, billetera, administración e IA. Sin cambios de API, permisos ni datos. Validación visual, compilación y pruebas de navegador pendientes. No se incorporan capacidades no soportadas por el backend.

## 3.5
Capa visual studio35.css y composición frontend; validar en navegador ambos temas y tamaños antes de aprobar.


### 3.8 — Refinamiento visual
Banner con imagen a altura completa y texto separado; selector de tema compartido y accesible; acciones administrativas dentro de barra lateral desplazable. Sin cambios en API, permisos ni datos. Validación visual pendiente.

## 3.9 — Búsqueda IA
El asistente devuelve IDs relacionados del catálogo activo consultado (hasta 30 recientes), validados por el servidor. El botón Ver resultados abre el catálogo existente filtrado por IDs, conserva orden de relevancia y permite volver a la búsqueda normal. Sin cambios CSS, permisos ni cuotas. Prueba de integración real pendiente.


### 3.9.1 — Búsqueda resiliente
La búsqueda navega automáticamente al catálogo. Si Workers AI falla o no devuelve coincidencias, se consulta el catálogo público y se ordenan publicaciones activas por coincidencia textual, modalidad y presupuesto explícito. Sin cambios de seguridad, estilos ni base de datos.

## 3.9.2 — Ficha de publicación
Detalle responsive en dos columnas, descripción con saltos de línea y guía de contenido para vendedores. Se conserva el campo description existente, sin migraciones ni cambios de API.


### 3.9.3 — Página de producto
Vista interna independiente, favoritos existentes, publicaciones activas de la misma modalidad y características opcionales guardadas en descripción. Sin cambios de API ni esquema. Una imagen por publicación según modelo existente. Pruebas SQL y sintaxis superadas; navegador y build pendientes.

## 3.9.4 — Detalle de página completa
Sin desplazamiento interno ni sombra modal; acción comercial antes del vendedor, con permisos existentes y explicación de indisponibilidad. Validación visual pendiente.
