# ADR-043 — Organización JSON de datos de eventos SSE
Estado: aceptado · 2026-11-28.

Decisión: usar objetos JSON en los datos de eventos SSE. Los eventos de progreso transportan identificador de consulta y etapa; completed transporta el resultado público validado, artículos recuperados, correspondencia de referencias y token temporal; error transporta código y mensaje comprensible sin detalles técnicos sensibles. No exponer embeddings, puntuaciones, métricas experimentales ni respuestas provisionales. Ver [diseño de presentación](../architecture/15-legal-prompt.md) y [diseño API](../architecture/07-api-design.md).

Motivo: permitir que el navegador interprete de forma predecible los estados y separe progreso, resultado y fallo, manteniendo la privacidad y trazabilidad acordadas.

Consecuencias: los ejemplos de campos son ilustrativos; los esquemas Pydantic, contrato completo de Consultation, catálogo de errores, negociación HTTP y desconexiones requieren concreción. No se agregan tablas ni endpoints. Sin implementación ni pruebas.
