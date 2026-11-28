# ADR-019 — Chunking por artículo completo
Estado: aceptado · 2026-11-28.

Contexto: el corpus tiene un Markdown por artículo, con incisos y numerales que pueden depender entre sí. Preservar la unidad jurídica y simplificar recuperación y feedback.

Decisión: un artículo completo como chunk y un embedding por versión indexada. Conservar título si existe, número y contenido íntegro; no dividir automáticamente ni truncar silenciosamente. Reportar artículos que excedan la capacidad del modelo para revisión; no sustituir versiones activas por datos incompletos. Mantener las ocho tablas existentes. Ver [especificación](../architecture/12-ingestion.md).

Alternativas aplazadas: chunking por incisos, ventanas fijas, estrategias jerárquicas o múltiples embeddings por artículo.

Consecuencias: mantiene unidad jurídica y simplifica trazabilidad, pero artículos extensos pueden diluir relevancia semántica o exceder capacidad de embeddings o generación. Evaluar distribución de longitudes y límites reales. La serialización de entrada y política de excepciones se definirán tras pruebas. Sin implementación ni mediciones.
