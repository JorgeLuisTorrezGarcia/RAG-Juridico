# ADR-044 — Cancelación de consultas abandonadas y desconexiones SSE
Estado: aceptado · 2026-11-28.

## Contexto
El MVP comunica progreso y resultado validado mediante SSE sobre el POST de consultas. Completar una inferencia abandonada puede consumir CPU, GPU y memoria sin beneficio inmediato al usuario.

## Decisión
- Durante la búsqueda: detener el procesamiento cuando sea posible.
- Durante la generación: intentar cancelar la inferencia de Qwen3 en Ollama y liberar recursos; evitar etapas posteriores innecesarias.
- Si la respuesta completa y validada ya fue persistida antes de la desconexión: conservarla para investigación.
- Para consultas interrumpidas: registrar solo información mínima necesaria para estadísticas; no almacenar respuestas parciales.
- No reanudar el SSE ni reenviar automáticamente la consulta en el MVP.

## Consecuencias
La cancelación es de mejor esfuerzo. Cerrar la conexión SSE no garantiza que Ollama detenga inmediatamente la inferencia. Verificar la propagación de cancelación, liberación de recursos y carreras entre desconexión y persistencia. Quedan pendientes campos mínimos, mecanismo técnico y pruebas de cada etapa. No se agregan endpoints ni se modifica el esquema por esta decisión. Sin implementación ni pruebas.

Véanse [ADR-041](ADR-041-sse-consultation-progress.md), [ADR-042](ADR-042-sse-event-types.md) y [ADR-043](ADR-043-sse-json-payloads.md).
