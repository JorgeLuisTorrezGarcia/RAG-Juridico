# ADR-002 — Doble recuperación
Estado: aceptado · 2026-11-28. Límites iniciales de recuperación sustituidos por [ADR-007](ADR-007-retrieval-limits.md); el resto de la decisión permanece vigente.

Contexto: comparar relevancia sobre las mismas preguntas.

Decisión: ejecutar semántica e híbrida, reutilizar embedding y resultados semánticos; hasta 20 por estrategia y top 5 híbrido para una única respuesta. Hasta 20 híbridos evaluables, 5 visibles inicialmente. RRF aprobado posteriormente mediante [ADR-015](ADR-015-rrf-hybrid-retrieval.md).

Alternativas descartadas: selector público de estrategia y dos respuestas generadas.

Consecuencias: resultados comparables por consulta; artículos exclusivos de la semántica necesitan evaluación interna, y feedback visible presenta sesgo de exposición.
