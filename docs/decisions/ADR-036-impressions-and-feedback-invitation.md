# ADR-036 — Medición de exposición e invitación a feedback
Estado: aceptado · 2026-11-28.

Decisión: registrar una impresión cuando al menos el 50 % de la tarjeta del resultado híbrido permanece visible durante un segundo continuo, mediante IntersectionObserver. Conservar la primera fecha de exposición utilizando el endpoint existente. Sustituir la etiqueta genérica de expansión por una invitación explícita a revisar los artículos adicionales y aportar feedback; redacción propuesta: «Revisar y valorar más artículos». Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: medir exposición con más precisión que la entrega al navegador e incentivar la participación en la evaluación de relevancia. Mantener valoración voluntaria, opciones neutrales, sin bloqueo ni preselección. La ausencia de valoración no equivale a irrelevancia. La exposición no demuestra lectura; considerar sesgo de autoselección.

Consecuencias: requiere temporización continua, reinicio al perder visibilidad, pruebas en dispositivos y entrega idempotente. Redacción final, exposición de panel/modal, agrupación y reintentos pendientes. No agregar tablas ni endpoints. Sin implementación ni pruebas.
