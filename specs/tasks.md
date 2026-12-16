# Plan de ejecución intensivo
Estimación optimista, no garantía. Priorizar flujo completo sobre cantidad de pantallas.
- [x] T01 Consolidar borrador SDD y reglas.
- [ ] T02 Revisar contratos, modelo físico, migraciones y diagramas UML/C4.
- [ ] T03 Crear proyecto Worker/Hono/React y configurar D1 local.
- [ ] T04 Autenticación, adaptador UNSCH demo, perfiles y permisos.
- [ ] T05 Catálogo, publicaciones, ofertas y necesidades.
- [ ] T06 Billetera simulada y venta completa con QR/PIN.
- [ ] T07 Alquiler, garantías y trueques.
- [ ] T08 Tutorías, capacidad y reservas.
- [ ] T09 Mensajes, reseñas, disputas, administración y plazos.
- [ ] T10 Pruebas funcionales y de seguridad; corregir fallos.
- [ ] T11 Despliegue Cloudflare y pruebas de carga controladas.
- [ ] T12 Documento académico, manual y evidencias reales.
Dependencias: T02→T03→T04→T05→T06; T07–T09 dependen de T06; T10→T11→T12. Si falta tiempo, documentar requisitos no implementados; no simular resultados de pruebas.

## Incremento 1.3
- [x] Cabecera comercial, filtros y ordenamiento cliente.
- [x] API pública de perfiles y vista de reseñas.
- [x] Menú de cuenta y ajustes de login.
- [x] URLs HTTPS de catálogo demo y resumen de compra.
- [ ] Validar URLs, compilación y navegación en navegador.
- [ ] Checkout por etapas, comprobantes y pruebas de pagos.

## v1.4
- [x] Migración de perfil académico y ficha administrativa.
- [x] Refinamiento visual y referencia QR.
- [ ] Validar compilación y flujos en navegador.

## Incremento 1.5
- [x] Perfil propio, presentación de reseñas, tema persistente, accesos de configuración, confirmaciones de billetera y datos demo.
- [x] Validación sintáctica TypeScript y migraciones SQLite.
- [ ] Pruebas navegador y API integradas; contraste visual completo.
- [ ] Checkout por etapas, mensajería independiente y coordinación, reportes avanzados.

## Commerce 1.6
Venta: requested → accepted → held → completed. Solo comprador paga después de aceptación; saldo demo previamente recargado, retención atómica por trigger. Chat privado existente habilitado tras aceptación. Propuesta de entrega con confirmación de contraparte; campos payment_method, delivery_place, delivery_at, delivery_proposer, delivery_confirmed. Pruebas de navegador pendientes. Otras modalidades conservan flujo anterior.

## v1.7 Trust
- Historial privado de billetera (200 movimientos), comprobante TXT simulado por movimiento, identificador de retiro y fecha/notificación de reseña. Corrección de confirmación QR/PIN. Validación integral pendiente.

## 1.8 Control Center
- GET /api/admin/control: solo administrador; fechas inclusivas, hasta 500 operaciones y eventos, 90 días con actividad; saldos actuales sin filtro temporal.
- Auditoría de consultas de ficha y generación de recuperación, sin guardar códigos secretos. Migración 0009 admin_audit.
- Exportación CSV filtrada, importes en céntimos. Pruebas de navegador y autorización pendientes.

- [x] QA: cancelación de compra antes del pago y avisos.
- [x] QA: pruebas SQLite de retención, liquidación y comisión.
- [ ] QA: compilación Vite y pruebas API/navegador con dependencias instaladas.
- [ ] QA: validar alquiler, trueque, tutoría, retiros y contraste visual de extremo a extremo.

## Cierre 2.0
Entrega académica acumulativa; consultar docs/ACEPTACION-2.0.md para requisitos pendientes y docs/DESPLIEGUE.md para configuración. Inventario OpenAPI sincronizado con rutas; esquemas completos y pruebas HTTP pendientes.


## Experiencia 2.1
2.1: cambios implementados; SQL y sintaxis verificados; pruebas de navegador y contraste pendientes.


## Revisión 2.2
2.2: [x] revisión estática de chat, contraste, navegación y progreso; [x] actualizar contratos y diagramas; [ ] compilación npm y pruebas visuales con dos cuentas; [ ] completar esquemas API restantes.


## Royal Blue 3.0
3.0: [x] tokens, tarjetas, navegación, filtros móviles, contador y estado vacío. [ ] prueba visual en navegador, contraste integral y compilación npm. [ ] centro de mensajes y favoritos pendientes.


## Royal Blue Premium 3.1
3.1: implementar catálogo premium y favoritos locales; pendiente prueba visual, compilación completa y centro de mensajes independiente.

## 3.2 — Workers AI
- Asistente autenticado, búsqueda sobre hasta 30 publicaciones activas recientes y redacción de borradores.
- Binding AI, modelo Llama 3.1 8B fast, máximo 250 tokens de salida; 5 intentos por cuenta y 40 globales por día UTC.
- Sin acceso a operaciones financieras; revisión humana de respuestas. Validar inferencia remota y cuota real antes de producción.

## 3.3 Seguridad
Turnstile con Siteverify y validación de hostname/acción; límites D1 por IP y usuario; configuración Free y pruebas pendientes de integración real. Ver docs/SEGURIDAD-3.3.md.


## 3.4 — Premium Experience
Capa visual compartida para catálogo, autenticación, perfil, operaciones, billetera, administración e IA. Sin cambios de API, permisos ni datos. Validación visual, compilación y pruebas de navegador pendientes. No se incorporan capacidades no soportadas por el backend.

## 3.5
- [x] Capa visual y composición.
- [x] Pruebas SQL y sintaxis TSX.
- [ ] Build, pruebas visuales y funcionales en navegador.


### 3.6 — Refinamiento visual
Corrección de contraste de accesos, panel de filtros, navegación adaptable, banner, autenticación y asistente. Sin cambios en API ni reglas de negocio. Validación visual pendiente.

## 3.7 — Acceso editorial
Rediseño visual de login y registro con fotografía remota HTTPS, campos con iconos, control accesible de visibilidad de contraseña y enlaces de acceso. Sin cambios de autenticación, Turnstile, API o datos. Validación visual y compilación pendientes.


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


### 3.9.6 — Recarga desde pago
Acceso directo a billetera desde el pago pendiente y retorno a la misma operación; el saldo se consulta nuevamente al volver. Sin cambios de API ni reglas financieras.


### 3.9.7 — Encabezado persistente
El encabezado comercial permanece visible al desplazar la página mediante CSS sticky. Se conserva la navegación, el tema y las acciones existentes. Validación visual en navegador pendiente.

## 4.0
- [x] Pruebas unitarias de búsqueda y SQL.
- [ ] Compilar, sembrar y verificar en navegador.
- [ ] Configurar D1, secretos y Turnstile remoto.
