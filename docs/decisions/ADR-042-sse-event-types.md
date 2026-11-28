# ADR-042 — Tipos de eventos SSE e integración con fetch
Estado: aceptado · 2026-11-28.

Decisión: utilizar searching, generating, validating y retrying como eventos de progreso; completed para el resultado final validado y error para fallos de procesamiento. Mantener POST /api/v1/consultations y consumir el flujo SSE mediante fetch en JavaScript. No transmitir tokens provisionales, no añadir endpoints. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: comunicar transiciones reales con un contrato inicial sencillo y compatible con el envío de preguntas por POST.

Consecuencias: se proponen reglas de secuencia, abstención sin generación, un solo evento terminal cuando sea posible y persistencia previa a completed. Los payloads detallados, negociación de contenido, manejo HTTP, desconexiones y adaptador de streaming síncrono requieren decisiones y pruebas. No se ha implementado ni probado; no se modifican tablas.
