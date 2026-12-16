# Especificación funcional v1.0

## Alcance
Fases 1–3: ventas, alquileres, trueques, tutorías y servicios. Fase 4 excluida: pagos reales, tiendas y expansión.

## Reglas
- RN-01: Solo estudiantes de una universidad pueden registrarse.
- RN-02: Correo institucional y matrícula vigente.
- RN-03: Catálogo público.
- RN-04: Solo estudiantes verificados operan.
- RN-05: Retiro 24 h después de completar.
- RN-06: Garantía fijada por propietario.
- RN-07: Comisión 5 %.
- RN-08: Disputa por acuerdo mutuo primero.
- RN-09: Administrador resuelve si no hay acuerdo.
- RN-10: Precio fijo o negociable.
- RN-11: QR o PIN alternativo.
- RN-12: Liberación tras 48 h desde entrega documentada si no hay disputa y existe evidencia válida.
- RN-13: Encuentros preferentemente campus o lugares públicos.
- RN-14: Estudiantes verificados pueden publicar.
- RN-15: Reseñas bilaterales tras completar.
- RN-16: Publicaciones de necesidades.
- RN-17: Penalización de alquiler acordada y verificada.
- RN-18: Clases individuales y grupales.
- RN-19: Contacto solo tras aceptación.
- RN-20: Universidad UNSCH.
- RN-21: Integración universitaria autorizada; simulación en MVP.
- RN-22: Proveedor asume comisión.
- RN-23: Garantía sin comisión.
- RN-24: Trueque sin dinero gratuito.
- RN-25: 5 % sobre diferencia monetaria del trueque.
- RN-26: Entrega por encuentro acordado.
- RN-27: Vendidos visibles como vendidos.
- RN-28: Imágenes públicas por URL, sin R2.

## Requisitos funcionales

### Usuarios
- RF-01: Registrar.
- RF-02: Iniciar y cerrar sesión.
- RF-03: Verificar correo institucional.
- RF-04: Validar matrícula.
- RF-05: Editar perfil y foto.
- RF-06: Recuperar contraseña.

### Publicaciones
- RF-07: CRUD propio.
- RF-08: Catálogo público.
- RF-09: Buscar y filtrar.
- RF-10: Precio fijo o negociable.
- RF-11: Publicar necesidades.
- RF-12: Ofertas y contraofertas.

### Ventas
- RF-13: Solicitar compra.
- RF-14: Aceptar o rechazar.
- RF-15: Acordar entrega.
- RF-16: Confirmar recepción QR/PIN.

### Alquiler
- RF-17: Precio y garantía.
- RF-18: Reservar fechas.
- RF-19: Evidencias de entrega.
- RF-20: Confirmar devolución.
- RF-21: Devolver garantía.
- RF-22: Penalizaciones acordadas.

### Trueque
- RF-23: Proponer intercambio.
- RF-24: Contraofertar.
- RF-25: Diferencia monetaria.
- RF-26: Confirmación bilateral.

### Servicios
- RF-27: Publicar servicio.
- RF-28: Configurar horarios.
- RF-29: Reservar individual o grupal.
- RF-30: Modalidad presencial o virtual.
- RF-31: Enlace externo.
- RF-32: Confirmar inicio y fin.
- RF-33: Entregables básicos.

### Billetera
- RF-34: Recarga simulada.
- RF-35: Consultar saldos.
- RF-36: Retener fondos.
- RF-37: Calcular comisión.
- RF-38: Liberar fondos.
- RF-39: Solicitar retiro tras 24 h.
- RF-40: Historial.
- RF-41: Reembolso.

### Comunicación
- RF-42: Mensajes internos.
- RF-43: Notificaciones.
- RF-44: Calificar contraparte.
- RF-45: Consultar reseñas.
- RF-46: Compartir contacto tras aceptación.

### Administración
- RF-47: Gestionar verificaciones.
- RF-48: Reportar.
- RF-49: Abrir disputa y evidencias.
- RF-50: Registrar acuerdo.
- RF-51: Resolver disputa.
- RF-52: Suspender cuentas.
- RF-53: Auditoría.

## Requisitos no funcionales
- RNF-01: p95 menor a 2 s bajo carga de prueba definida.
- RNF-02: Ejecución distribuida Workers.
- RNF-03: Pruebas de concurrencia.
- RNF-04: Hash seguro.
- RNF-05: Autorización por rol y propiedad.
- RNF-06: HTTPS.
- RNF-07: Sin saldo negativo ni gasto doble.
- RNF-08: Responsive.
- RNF-09: Capas y módulos.
- RNF-10: Wrangler.
- RNF-11: Auditoría.
- RNF-12: Privacidad.
- RNF-13: Cuotas gratuitas.
- RNF-14: Atomicidad financiera.
- RNF-15: Disponibilidad evaluada sin prometer SLA.

## Historias y criterios de aceptación prioritarios
| Historia | Requisitos | Criterio verificable |
|---|---|---|
| Registro | RF-01–04 | Correo no autorizado o matrícula inactiva impide operar; simulación identificada. |
| Venta | RF-13–16 | Saldo suficiente, aceptación, retención, confirmación única y producto vendido visible. |
| Alquiler | RF-17–22 | Fechas no solapadas, garantía sin comisión, evidencia de entrega y devolución; daños no se cobran unilateralmente. |
| Trueque | RF-23–26 | Ambas partes confirman; sin dinero no hay comisión. |
| Tutoría | RF-27–33 | Capacidad no excedida; enlace privado; confirmación de sesión. |
| Billetera | RF-34–41 | Recarga simulada; no retiro antes de 24 h; no gasto duplicado. |
| Reputación | RF-44–45 | Una reseña por participante y operación completada. |
| Disputa | RF-49–51 | Congela fondos; acuerdo bilateral o resolución auditada. |

## Pendientes de validación
Dominio institucional exacto, API autorizada, proveedor de correo, reglas detalladas de cancelación y no asistencia. Para MVP: cancelación previa a aceptación sin cargo; posteriores a retención requieren acuerdo o revisión administrativa. Evidencias privadas no se publican por URL. Liberación automática exige evidencia validada, no solo declaración unilateral.

## Incremento 1.3: experiencia comercial
- RF: visitante puede buscar desde la cabecera, filtrar por tipo y precio y ordenar resultados visibles sin autenticación.
- RF: perfil público de estudiante verificado muestra nombre, fotografía, publicaciones visibles y reseñas; excluye correo y código universitario.
- RF: configuración privada accesible desde menú de cuenta; login permite mostrar contraseña y conserva recuperación.
- RF: resumen de compra indica método saldo simulado, importe publicado y retención al aceptar. No se realiza cobro real.
- Criterios de aceptación: acceso público al catálogo, filtros combinables, perfil sin datos privados, navegación a login para compra, preservación del panel administrativo. Validación integral pendiente.

## v1.4
- RF: ficha administrativa individual y exportación de historial (solo administrador); datos académicos declarados, no verificación automática.
- RF: navegación administrativa al catálogo público sin operar como estudiante.
- RF: referencia QR personal con advertencia de no transferir; no constituye integración de pagos.
- CA: usuario no administrador recibe 403 en ficha privada; correo y código no se exponen en perfil público.

## Incremento 1.5
- Perfil propio público para estudiantes verificados; reseñas con autor y foto pública, sin datos privados.
- Tema persistente y superficies con contraste; accesos rápidos de configuración.
- Recarga y retiro simulados muestran confirmación y generan aviso; retiro insuficiente devuelve mensaje explícito.

## Commerce 1.6
Venta: requested → accepted → held → completed. Solo comprador paga después de aceptación; saldo demo previamente recargado, retención atómica por trigger. Chat privado existente habilitado tras aceptación. Propuesta de entrega con confirmación de contraparte; campos payment_method, delivery_place, delivery_at, delivery_proposer, delivery_confirmed. Pruebas de navegador pendientes. Otras modalidades conservan flujo anterior.

## v1.7 Trust
- Historial privado de billetera (200 movimientos), comprobante TXT simulado por movimiento, identificador de retiro y fecha/notificación de reseña. Corrección de confirmación QR/PIN. Validación integral pendiente.

## 1.8 Control Center
- GET /api/admin/control: solo administrador; fechas inclusivas, hasta 500 operaciones y eventos, 90 días con actividad; saldos actuales sin filtro temporal.
- Auditoría de consultas de ficha y generación de recuperación, sin guardar códigos secretos. Migración 0009 admin_audit.
- Exportación CSV filtrada, importes en céntimos. Pruebas de navegador y autorización pendientes.

### QA 1.9
La compraventa sin pago (requested o accepted) puede cancelarse por cualquiera de las partes; ambas reciben aviso. No se permite cancelar mediante esta ruta una operación pagada. La aceptación no debita saldo. El pago debe rechazar saldo insuficiente y ventas duplicadas.

## Cierre 2.0
Entrega académica acumulativa; consultar docs/ACEPTACION-2.0.md para requisitos pendientes y docs/DESPLIEGUE.md para configuración. Inventario OpenAPI sincronizado con rutas; esquemas completos y pruebas HTTP pendientes.


## Experiencia 2.1
RF-21: chat limpia borrador tras éxito, conserva ante error; avisos nuevos abren operación exacta y se marcan individualmente; modo oscuro legible; compra con dos pasos de pago y guía por estado.


## Revisión 2.2
RF-22: bloquear edición durante envío; distinguir etapa actual de etapas terminadas; destacar pedido enlazado. Avisos históricos sin destino abren lista general. Pago sigue siendo simulado y requiere saldo previo.


## Royal Blue 3.0
RF-UX-30: Royal Blue, navegación activa, tarjetas compactas, filtros plegables en móvil, contador y estado vacío coherentes. Criterios: conservar acciones y legibilidad en ambos temas; validar visualmente a 360 y 1280 px.


## Royal Blue Premium 3.1
RF-UI31: navegación rápida, categorías con iconos, favoritos locales persistentes por navegador (no sincronizados con cuenta), acceso al tema para visitantes.

## 3.2 — Workers AI
- Asistente autenticado, búsqueda sobre hasta 30 publicaciones activas recientes y redacción de borradores.
- Binding AI, modelo Llama 3.1 8B fast, máximo 250 tokens de salida; 5 intentos por cuenta y 40 globales por día UTC.
- Sin acceso a operaciones financieras; revisión humana de respuestas. Validar inferencia remota y cuota real antes de producción.

## 3.3 Seguridad
Turnstile con Siteverify y validación de hostname/acción; límites D1 por IP y usuario; configuración Free y pruebas pendientes de integración real. Ver docs/SEGURIDAD-3.3.md.


## 3.4 — Premium Experience
Capa visual compartida para catálogo, autenticación, perfil, operaciones, billetera, administración e IA. Sin cambios de API, permisos ni datos. Validación visual, compilación y pruebas de navegador pendientes. No se incorporan capacidades no soportadas por el backend.

## 3.5 Studio Premium
Rediseño visual de portada, catálogo, formularios, operaciones y consola administrativa. Sin cambios de contratos ni reglas. Ver docs/DISENO-3.5.md para pruebas y límites.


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

### 3.9.5
El chat limpia el borrador tras éxito y muestra errores locales. El pago consulta saldo disponible, informa faltantes y muestra errores junto a la acción. Se conserva la retención atómica existente.


### 3.9.6 — Recarga desde pago
Acceso directo a billetera desde el pago pendiente y retorno a la misma operación; el saldo se consulta nuevamente al volver. Sin cambios de API ni reglas financieras.


### 3.9.7 — Encabezado persistente
El encabezado comercial permanece visible al desplazar la página mediante CSS sticky. Se conserva la navegación, el tema y las acciones existentes. Validación visual en navegador pendiente.

## 4.0 — Entrega académica
Cuatro perfiles ficticios, 12 publicaciones previstas, pruebas unitarias de búsqueda y guía de despliegue. QR personal retirado para publicación segura.
