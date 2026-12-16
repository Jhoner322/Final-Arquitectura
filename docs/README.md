# Diseño técnico v1.1
Diagramas Mermaid editables; abrir en un visor Mermaid. El diagrama de casos de uso es una aproximación gráfica, no notación UML estricta. El ER resume relaciones principales.
## Validación
Migración ejecutada en SQLite local en memoria: 20 tablas, integrity_check correcto. No se ha ejecutado en D1 remoto ni renderizado los diagramas.
## Pendientes de implementación
La API debe aplicar autorización, transiciones válidas, verificación de matrícula simulada, códigos de un uso, redondeo de comisión al céntimo, evidencias privadas, liquidación idempotente con asientos balanceados y comprobación atómica de saldo, capacidad y solapamientos. Las fechas de aplicación serán UTC ISO 8601 normalizadas; no comparar formatos mixtos. La liberación a 48 h exige evidencia validada y ausencia de disputa; el retiro se habilita 24 h después de completar. No se ha implementado el motor financiero. La integración UNSCH requiere autorización.
## Decisiones
Evidencia privada limitada provisionalmente a 256 KiB por registro; sin R2. NGINX local es opcional y no equivale al servicio administrado de Cloudflare.
## Aplicación futura
Tras configurar el binding D1 en Wrangler: `npx wrangler d1 migrations apply unimarket-db --local`. No ejecutar sobre una base existente sin revisar.
