# Recuperación híbrida mediante RRF
Versión 0.1.1 — 2026-11-28. Algoritmo inicial aprobado; parámetros y rendimiento pendientes de pruebas. Sin implementación.

## Decisión
Reciprocal Rank Fusion (RRF) sin ponderaciones: combinar ranking semántico exacto (pgvector, similitud coseno) y ranking léxico (PostgreSQL FTS en español, ts_rank_cd como propuesta inicial). No sumar directamente puntuaciones incompatibles. RRF(d) = sum(1/(k + rank_i(d))) para las listas donde aparece d; posiciones empiezan en 1 y contribución ausente es 0. k=60 inicial configurable, distinto de top_k.

## Flujo
1. Generar una vez el embedding de la consulta.
2. Recuperar candidatos semánticos exactos sobre versiones activas del mismo modelo; reutilizar ranking para la salida semántica top 10 y la fusión.
3. Recuperar candidatos léxicos sobre el mismo conjunto de versiones activas, con FTS en español. Propuesta inicial: websearch_to_tsquery y ts_rank_cd; considerar referencias explícitas a artículos en pruebas.
4. Fusionar la unión por article_version_id mediante RRF, sin duplicados internos. Ordenar por RRF descendente y, en empate, article_version_id ascendente como criterio determinista inicial. Ordenar también rankings de entrada de forma determinista.
5. Persistir hasta 10 semánticos y 10 híbridos en las dos ejecuciones existentes; hasta 5 híbridos como contexto y visibles inicialmente. No exponer resultados semánticos experimentales.
6. Registrar puntuaciones originales disponibles (NULL cuando no calculadas), puntuación final por estrategia, posiciones finales, modelo, tiempos y configuración. Guardar k, profundidad solicitada y efectiva, métrica, método léxico, desempate y versión del algoritmo. Las posiciones de entrada de los candidatos finales pueden registrarse en configuration JSONB como propuesta para trazabilidad, sin añadir tablas ni persistir candidatos descartados como retrieval_results.

## Parámetros
- RAG_RRF_K=60 (aprobado como valor inicial, no óptimo demostrado).
- RAG_HYBRID_CANDIDATE_K=20 (propuesta inicial por lista; mínimo top_k, ajustar tras pruebas).
- RAG_RETRIEVAL_TOP_K=10 y RAG_CONTEXT_TOP_K=5 (decisiones previas).
- Sin pesos, reranker ni HNSW inicialmente. Los rankings pueden tener menos candidatos; no rellenar con resultados irrelevantes artificiales.
- Si una búsqueda válida no encuentra coincidencias, fusionar las listas disponibles; no confundir vacío con fallo técnico. Política de fallo operativo pendiente de implementación.

## Evaluación
Comparar con semántica sola usando mismas consultas y versiones, relevancia jurídica independiente y latencias; evaluar candidatos y alternativas de fusión en benchmark separado. Feedback voluntario híbrido no es suficiente para comparación imparcial. Mantener investigación personal [abierta](../research/01-hybrid-retrieval.md). RRF puede favorecer coincidencias en ambas listas y no garantiza mejora en todas las consultas; valorar menciones exactas de artículos.

## Referencias
- [Cormack et al., SIGIR 2009](https://doi.org/10.1145/1571941.1572114).
- [pgvector: Hybrid Search](https://github.com/pgvector/pgvector#hybrid-search).
- [PostgreSQL: Controlling Text Search](https://www.postgresql.org/docs/current/textsearch-controls.html).

Protocolo formal definido en [ADR-051](../decisions/ADR-051-retrieval-evaluation-protocol.md) y [evaluación](../research/02-evaluation-protocol.md): comparación offline pareada, nDCG@10 primaria y baseline FTS fuera del flujo público. [ADR-052](../decisions/ADR-052-feedback-research-reranker.md) separa feedback híbrido y juicios expertos. Sin cambios de algoritmo ni mediciones.
