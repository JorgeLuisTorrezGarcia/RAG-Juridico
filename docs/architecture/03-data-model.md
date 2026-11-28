# Modelo de datos
Versión 0.3.0 — modelo lógico y físico aprobados; DDL de referencia aún no ejecutado.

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
 text source_key UK
 text name
 text type
 text official_url
 timestamptz created_at
 timestamptz updated_at
 }
 ARTICLES {
 bigint id PK
 bigint document_id FK
 text number
 timestamptz created_at
 }
 ARTICLE_VERSIONS {
 bigint id PK
 bigint article_id FK
 integer version
 text title
 text content
 text source_url
 text content_hash
 vector embedding "1024 nominal"
 text embedding_model
 boolean is_active
 tsvector search_vector
 timestamptz created_at
 }
 QUERIES {
 uuid id PK
 text question
 text answer
 text generation_model
 text prompt_version
 text status
 integer embedding_ms
 integer generation_ms
 integer total_ms
 timestamptz created_at
 }
 RETRIEVAL_RUNS {
 bigint id PK
 uuid query_id FK
 text strategy
 text embedding_model
 integer top_k
 integer duration_ms
 jsonb configuration
 timestamptz created_at
 }
 RETRIEVAL_RESULTS {
 bigint id PK
 bigint retrieval_run_id FK
 bigint article_version_id FK
 integer rank
 double semantic_score
 double lexical_score
 double final_score
 boolean used_as_context
 timestamptz displayed_at
 }
 ANSWER_FEEDBACK {
 bigint id PK
 uuid query_id FK
 boolean is_useful
 timestamptz created_at
 timestamptz updated_at
 }
 ARTICLE_FEEDBACK {
 bigint id PK
 bigint retrieval_result_id FK
 boolean is_relevant
 timestamptz created_at
 timestamptz updated_at
 }
```
## Reglas
- Una consulta completada normalmente tiene dos ejecuciones; hasta 10 resultados por estrategia (20 registros totales como máximo en la configuración inicial; top_k configurable). Pueden repetirse artículos entre estrategias.
- Una versión activa como máximo por artículo; activo no significa jurídicamente vigente. Conservar versiones referenciadas. Cada versión indexada representa un artículo completo y tiene un embedding; no se añade tabla de chunks (ver [ADR-019](../decisions/ADR-019-article-level-chunking.md)).
- prompt_version identifica una plantilla inmutable versionada en Git; no requiere tabla propia.
- status solo COMPLETED o FAILED (decisión aprobada). Persistir al finalizar o capturar error, sin PROCESSING. Fallos abruptos pueden no quedar registrados; answer y tiempos parciales admiten ausencia cuando corresponda (propuesta).
- configuration registra parámetros experimentales; RRF sin ponderaciones aprobado con constante inicial 60; profundidad interna provisional y parámetros efectivos registrados en configuration. Ver [diseño de recuperación](11-hybrid-retrieval.md) y [ruta de investigación personal](../research/01-hybrid-retrieval.md). Distinguir tiempo compartido de embedding/búsqueda semántica al comparar latencias.
- Ausencia de fila de feedback significa no evaluado; no equivale a irrelevante. Registrar qué resultados se usaron como contexto y cuáles se mostraron.
- Pregunta y respuesta persistidas filtradas; no historial público.

## Estrategia vectorial inicial (aprobada)
- Búsqueda exacta de vecinos más cercanos con pgvector, sin índice vectorial aproximado HNSW ni IVFFlat inicialmente. Buscar sobre versiones activas y vectores compatibles con el modelo de consulta.
- Utilizar la búsqueda exacta como referencia experimental. Medir latencia de recuperación, tamaño del corpus y consumo de recursos antes de considerar HNSW; comparar también recall@k de vecinos frente a la referencia exacta. La exactitud del ranking vectorial no garantiza relevancia jurídica.
- HNSW queda fuera de la configuración inicial, no descartado permanentemente. Véase [ADR-010](../decisions/ADR-010-exact-vector-search.md).
- El índice textual GIN y las restricciones del diseño físico fueron aprobados posteriormente mediante ADR-011. VECTOR(1024) corresponde al BGE-M3 seleccionado (ADR-020); pendiente confirmar la salida efectiva en Ollama local antes de ejecutar migraciones.

## Diseño físico aprobado (2026-11-28)

Ver [DDL de referencia](08-database-schema.sql) y [ADR-011](../decisions/ADR-011-physical-data-model.md). Se mantienen ocho tablas. Todas las fechas del DDL usan TIMESTAMPTZ; BIGINT IDENTITY en identificadores internos y UUID para consultas. Se incorpora source_key único; title y source_url por versión; SHA-256; search_vector generado en español; embedding_ms; updated_at en valoraciones. Índice único parcial para máximo una versión activa; GIN parcial para búsqueda textual activa; índices adicionales en queries.created_at y retrieval_results.article_version_id. Sin HNSW inicial. Unicidad por consulta/estrategia, ranking y versión recuperada por ejecución, y valoración por consulta o resultado. RESTRICT protege conocimiento histórico; CASCADE elimina dependencias de consultas cuando proceda.

Reglas de aplicación: activar versiones en una transacción; normalizar identidad de artículos; calcular hash de contenido y metadatos versionados relevantes; filtrar por modelo de embeddings y versión activa; asegurar top_k y top 5 de contexto híbrido; validar token y pertenencia del resultado, registrar primera exposición con actualización condicional; mantener updated_at desde aplicación. El SQL no impone todas las reglas entre tablas: deben verificarse mediante servicios y pruebas. Evitar mantener transacciones abiertas durante inferencia. Registrar solo ejecuciones completadas cuando haya fallo parcial, sin inventar puntuaciones o tiempos.

Pendientes de implementación: comprobar el DDL con PostgreSQL/pgvector, traducir a Alembic/SQLAlchemy, confirmar dimensión de embeddings, implementación/pruebas de retención definida en ADR-050, estrategia de cambio de modelo, sincronización de corpus durante consultas, evaluación experta. El borrado en cascada es una regla técnica, no un plazo de retención. No se ha ejecutado SQL.

ADR-050: conservar consultas filtradas y datos dependientes 90 días desde created_at y purgar diariamente en transacciones cortas mediante CLI; CASCADE elimina resultados/feedback, no corpus. Copias cifradas 30 días, logs mínimos 14. No almacenar originales ni IP; sin cambios a las ocho tablas. Validar purga y restauración antes de publicación.

ADR-051/052: las ocho tablas mantienen trazabilidad operacional; benchmark sintético y juicios expertos se prepararán offline, sin nuevas tablas ni exportación de datos individuales de usuarios. Registrar configuración efectiva y tiempos de cada etapa; métricas de feedback con denominadores separados y agregados no identificables sujetos a ADR-050.
