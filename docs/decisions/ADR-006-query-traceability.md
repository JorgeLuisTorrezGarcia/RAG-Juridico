# ADR-006 — Trazabilidad de consultas
Estado: aceptado · 2026-11-28.

Decisión: conservar prompt_version asociado a plantilla inmutable en Git. QUERIES.status tendrá solo COMPLETED y FAILED; persistir al finalizar o capturar error. RETRIEVAL_RUNS distingue ejecuciones por estrategia y registra configuración experimental (modelo de datos aprobado; detalle físico pendiente).

Alternativas descartadas: tabla de prompts, tabla de estados y estado PROCESSING persistido.

Consecuencias: simplicidad; interrupciones abruptas pueden no quedar registradas. Definir campos nulos y tratamiento de resultados parciales al revisar el esquema.
