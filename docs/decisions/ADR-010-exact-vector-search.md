# ADR-010 — Búsqueda vectorial exacta inicial
Estado: aceptado · 2026-11-28.

Contexto: corpus jurídico inicial reducido, necesidad de una referencia experimental y evitar sobreingeniería.

Decisión: usar búsqueda exacta de vecinos más cercanos mediante pgvector, sin índice vectorial aproximado inicialmente. Mantener los límites top_k aprobados. Considerar HNSW únicamente si las mediciones justifican el cambio, comparando latencia, consumo de recursos y recall@k de vecinos contra el ranking exacto.

Alternativas: HNSW o IVFFlat desde el inicio.

Consecuencias: ranking exacto según la métrica vectorial elegida, no garantía de pertinencia jurídica; potencial aumento de latencia a medida que crece el corpus. HNSW es una optimización posible, no un requisito del MVP. La dimensión del vector, índice textual y DDL detallado no se aprueban mediante este ADR; el diseño físico se aprobó posteriormente mediante [ADR-011](ADR-011-physical-data-model.md), con dimensión aún provisional.
