# Modelo de datos
Versión 0.2.1 — modelo de datos lógico y búsqueda vectorial exacta inicial aprobados; DDL definitivo pendiente.

```mermaid
erDiagram
 DOCUMENTS ||--o{ ARTICLES : contains
 ARTICLES ||--|{ ARTICLE_VERSIONS : has
 QUERIES ||--o{ RETRIEVAL_RUNS : executes
 RETRIEVAL_RUNS ||--o{ RETRIEVAL_RESULTS : returns
 ARTICLE_VERSIONS ||--o{ RETRIEVAL_RESULTS : references
 QUERIES ||--o| ANSWER_FEEDBACK : receives
 RETRIEVAL_RESULTS ||--o| ARTICLE_FEEDBACK : receives
 DOCUMENTS {
 bigint id PK
 varchar name
 varchar type
 text official_url
 timestamp created_at
 timestamp updated_at
 }
 ARTICLES {
 bigint id PK
 bigint document_id FK
 varchar number
 varchar title
 timestamp created_at
 }
 ARTICLE_VERSIONS {
 bigint id PK
 bigint article_id FK
 integer version
 text content
 varchar content_hash
 vector embedding
 varchar embedding_model
 boolean is_active
 timestamp created_at
 }
 QUERIES {
 uuid id PK
 text question
 text answer
 varchar generation_model
 varchar prompt_version
 varchar status
 integer generation_ms
 integer total_ms
 timestamp created_at
 }
 RETRIEVAL_RUNS {
 bigint id PK
 uuid query_id FK
 varchar strategy
 varchar embedding_model
 integer top_k
 integer duration_ms
 jsonb configuration
 timestamp created_at
 }
 RETRIEVAL_RESULTS {
 bigint id PK
 bigint retrieval_run_id FK
 bigint article_version_id FK
 integer rank
 float semantic_score
 float lexical_score
 float final_score
 boolean used_as_context
 timestamp displayed_at
 }
 ANSWER_FEEDBACK {
 bigint id PK
 uuid query_id FK
 boolean is_useful
 timestamp created_at
 }
 ARTICLE_FEEDBACK {
 bigint id PK
 bigint retrieval_result_id FK
 boolean is_relevant
 timestamp created_at
 }
```
## Reglas
- Una consulta completada normalmente tiene dos ejecuciones; hasta 10 resultados por estrategia (20 registros totales como máximo en la configuración inicial; top_k configurable). Pueden repetirse artículos entre estrategias.
- Una versión activa como máximo por artículo; activo no significa jurídicamente vigente. Conservar versiones referenciadas.
- prompt_version identifica una plantilla inmutable versionada en Git; no requiere tabla propia.
- status solo COMPLETED o FAILED (decisión aprobada). Persistir al finalizar o capturar error, sin PROCESSING. Fallos abruptos pueden no quedar registrados; answer y tiempos parciales admiten ausencia cuando corresponda (propuesta).
- configuration registra parámetros experimentales; RRF y sus valores concretos pendientes de validar. Distinguir tiempo compartido de embedding/búsqueda semántica al comparar latencias.
- Ausencia de fila de feedback significa no evaluado; no equivale a irrelevante. Registrar qué resultados se usaron como contexto y cuáles se mostraron.
- Pregunta y respuesta persistidas filtradas; no historial público.

## Estrategia vectorial inicial (aprobada)
- Búsqueda exacta de vecinos más cercanos con pgvector, sin índice vectorial aproximado HNSW ni IVFFlat inicialmente. Buscar sobre versiones activas y vectores compatibles con el modelo de consulta.
- Utilizar la búsqueda exacta como referencia experimental. Medir latencia de recuperación, tamaño del corpus y consumo de recursos antes de considerar HNSW; comparar también recall@k de vecinos frente a la referencia exacta. La exactitud del ranking vectorial no garantiza relevancia jurídica.
- HNSW queda fuera de la configuración inicial, no descartado permanentemente. Véase [ADR-010](../decisions/ADR-010-exact-vector-search.md).
- El índice textual GIN, dimensión vectorial, campos nuevos y demás restricciones SQL del borrador físico se mantienen como propuestas pendientes de aprobación explícita.

Pendientes de diseño físico: nulabilidad, unicidad, índices, dimensiones vectoriales, política de borrado/retención, autorización de feedback anónimo, evaluación experta y estrategia de cambio de modelo de embeddings. No es DDL definitivo.
