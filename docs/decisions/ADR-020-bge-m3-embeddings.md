# ADR-020 — BGE-M3 como modelo inicial de embeddings
Estado: aceptado · 2026-11-28.

Contexto: el titular ya eligió e instaló BGE-M3 en Ollama. Corpus en español, chunking por artículo completo, pgvector y RRF aprobados.

Decisión: utilizar BGE-M3 mediante Ollama para embeddings densos de artículos y consultas, dimensión nominal 1024, búsqueda exacta por coseno. Mantener PostgreSQL FTS para léxico y RRF para fusión. Ver [especificación](../architecture/13-embedding-model.md).

Consecuencias: aprovecha instalación existente, soporte multilingüe y capacidad publicada de 8192 tokens. No implica garantía de calidad jurídica ni rendimiento local. Confirmar digest, dimensión, contexto efectivo y métricas antes de ingerir el corpus. No se ha ejecutado ni instalado nada desde esta conversación; el LLM generativo sigue pendiente de selección.
