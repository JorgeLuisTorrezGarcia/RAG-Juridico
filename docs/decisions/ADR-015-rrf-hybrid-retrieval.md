# ADR-015 — Recuperación híbrida mediante RRF
Estado: aceptado · 2026-11-28.

Contexto: combinar recuperación léxica y semántica sin calibrar escalas de puntuación incompatibles y continuar el MVP independientemente de la investigación personal.

Decisión: RRF sin ponderaciones, constante inicial configurable 60, reutilizar ranking semántico exacto y fusionar con PostgreSQL FTS. Mantener top 10 por estrategia y top 5 de contexto. Ver [especificación](../architecture/11-hybrid-retrieval.md). Profundidad de 20 candidatos por ranking, método de ranking léxico y desempate son propuestas operativas iniciales sujetas a pruebas.

Alternativas: combinación ponderada de puntuaciones normalizadas, weighted RRF, reranking posterior.

Consecuencias: fusión simple y reproducible, sin normalización de scores; no garantiza superioridad jurídica. Comparar resultados mediante juicios de relevancia y latencias; conservar investigación personal para posibles ajustes. No hay implementación ni resultados experimentales.
