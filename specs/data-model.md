# Modelo relacional preliminar
PK id TEXT salvo indicación. FK indicadas con →. Fechas UTC ISO 8601. Importes INTEGER en céntimos.
| Tabla | Campos principales |
|---|---|
| users | email UNIQUE, student_code UNIQUE, password_hash, name, photo_url, role, status |
| verifications | user_id → users, method, status, valid_until |
| categories | name UNIQUE |
| listings | owner_id → users, category_id → categories, type, title, description, price, negotiable, status |
| listing_images | listing_id → listings, url |
| offers | listing_id → listings, sender_id → users, amount, status |
| transactions | listing_id → listings, buyer_id/seller_id → users, type, amount, deposit, commission, status, delivered_at, completed_at, withdrawable_at |
| rentals | transaction_id UNIQUE → transactions, start_at, end_at, penalty_terms, returned_at |
| barters | transaction_id UNIQUE → transactions, offered_listing_id → listings, cash_payer_id → users |
| sessions | listing_id → listings, starts_at, ends_at, capacity, modality, meeting_url |
| bookings | transaction_id UNIQUE → transactions, session_id → sessions, status |
| wallets | user_id UNIQUE → users |
| wallet_movements | wallet_id → wallets, transaction_id nullable → transactions, journal_id, bucket, signed_amount, idempotency_key UNIQUE, created_at |
| confirmations | transaction_id → transactions, participant_id → users, stage, token_hash, expires_at, used_at |
| messages | transaction_id nullable → transactions, sender_id/recipient_id → users, body |
| reviews | transaction_id → transactions, author_id/target_id → users, rating, comment |
| disputes | transaction_id → transactions, opened_by → users, status, resolution |
| notifications | user_id → users, body, read_at |
| evidence | transaction_id → transactions, uploader_id → users, stage, private_content, created_at |
| auth_sessions | user_id → users, token_hash, expires_at |
## Restricciones
FK activas; rating 1–5; importes no negativos salvo movimientos firmados; comprador distinto de vendedor; reseña única por operación y autor. Reservas y alquileres se validan atómicamente contra capacidad y solapamiento. Fondos por buckets: disponible, retenido, pendiente, retirable; cuentas técnicas para contrapartida y comisión. Índices por estado/plazo, propietario, categoría y claves foráneas.
## Estados
Solicitada → aceptada → retenida → ejecución → pendiente confirmación → completada. Cancelación o disputa según etapa; resolución puede completar o reembolsar. Trueque gratuito omite retención. Alquiler incluye entrega y devolución. Ganancias disponibles 24 h tras completar; 48 h desde entrega documentada para confirmación automática elegible.
## Nota
Se agregan evidence y auth_sessions a las 18 tablas conceptuales previas. Modelo aún no es migración SQL ejecutable.

## Incremento 1.5
Sin cambios de esquema. Reseñas públicas: reviews.author_id → users.id; se exponen name y photo_url. Avisos de billetera en notifications.

## Commerce 1.6
Venta: requested → accepted → held → completed. Solo comprador paga después de aceptación; saldo demo previamente recargado, retención atómica por trigger. Chat privado existente habilitado tras aceptación. Propuesta de entrega con confirmación de contraparte; campos payment_method, delivery_place, delivery_at, delivery_proposer, delivery_confirmed. Pruebas de navegador pendientes. Otras modalidades conservan flujo anterior.

## v1.7 Trust
- Historial privado de billetera (200 movimientos), comprobante TXT simulado por movimiento, identificador de retiro y fecha/notificación de reseña. Corrección de confirmación QR/PIN. Validación integral pendiente.

## 1.8 Control Center
- GET /api/admin/control: solo administrador; fechas inclusivas, hasta 500 operaciones y eventos, 90 días con actividad; saldos actuales sin filtro temporal.
- Auditoría de consultas de ficha y generación de recuperación, sin guardar códigos secretos. Migración 0009 admin_audit.
- Exportación CSV filtrada, importes en céntimos. Pruebas de navegador y autorización pendientes.

Migración 0010: trigger sale_cancel_notice; notifica a ambas partes cuando una venta sin pago pasa a cancelled. No añade columnas.

## Cierre 2.0
Entrega académica acumulativa; consultar docs/ACEPTACION-2.0.md para requisitos pendientes y docs/DESPLIEGUE.md para configuración. Inventario OpenAPI sincronizado con rutas; esquemas completos y pruebas HTTP pendientes.


## Experiencia 2.1
Migración 0011: notifications.target_page y transaction_id opcionales; avisos históricos sin vínculo exacto conservan navegación general.


## Revisión 2.2
2.2: notifications.target_page y transaction_id son TEXT anulables (0011); read_at registra lectura. No hay cambios de esquema en 2.2. transactions conserva delivery_place, delivery_at, delivery_proposer y delivery_confirmed.
