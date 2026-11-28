# ADR-007 — Límites iniciales de recuperación
Estado: aceptado · 2026-11-28. Actualiza parcialmente [ADR-002](ADR-002-retrieval.md).

Contexto: reducir el volumen de resultados registrados y evaluables durante el MVP, manteniendo la comparación experimental.

Decisión: top_k inicial de 10 para cada estrategia (semántica e híbrida), hasta 20 registros de resultados por consulta; los primeros 5 híbridos alimentan al LLM y se muestran inicialmente, con hasta 10 híbridos evaluables voluntariamente. Mantener top_k configurable para experimentos futuros. No se modifica el esquema lógico por este cambio.

Alternativa: conservar 20 por estrategia (hasta 40 registros).

Consecuencias: menos registros y resultados evaluables, pero menor cobertura potencial de artículos relevantes en posiciones inferiores. El top_k de salida no determina necesariamente el tamaño de los conjuntos de candidatos internos de la búsqueda híbrida; la profundidad de candidatos inicial propuesta se documenta en [ADR-015](ADR-015-rrf-hybrid-retrieval.md) y requiere validación. Los resultados duplicados entre estrategias se conservan como registros independientes. La ausencia de valoración no implica irrelevancia.
