# Investigación 001 — Recuperación híbrida en RAG Jurídico

Fecha: 2026-11-28. Estado: pendiente de investigación personal. Responsable de investigar y redactar conclusiones: titular del proyecto. ChatGPT aporta sugerencias de estudio y podrá ayudar a contrastar los hallazgos cuando se solicite. No se establece fecha límite.

## Objetivo
Comprender la recuperación de información y justificar la selección del algoritmo híbrido para normativa boliviana, contrastando alternativas con evidencia en lugar de asumir que una es superior.

## Lo que voy a investigar por mi cuenta

- [ ] Fundamentos de Information Retrieval: relevancia, ranking, top-k, recuperación y evaluación.
- [ ] Búsqueda semántica: embeddings densos, similitud coseno, distancia euclidiana, búsqueda exacta con pgvector y diferencias frente a relevancia jurídica.
- [ ] Búsqueda léxica: TF-IDF, BM25, tokenización, stemming y stop words; PostgreSQL FTS (tsvector, tsquery, websearch_to_tsquery, ts_rank, ts_rank_cd, GIN, configuración spanish). Distinguir funciones nativas de PostgreSQL de BM25.
- [ ] Recuperación híbrida: cuándo se complementan búsqueda léxica y semántica, referencias explícitas a artículos, sinónimos y lenguaje cotidiano.
- [ ] RRF: fórmula, constante de fusión k (distinta de top_k de recuperación), posiciones, candidatos ausentes, empates y deduplicación por versión del artículo.
- [ ] Alternativas: combinación convexa/ponderada de puntuaciones normalizadas, weighted RRF; cross-encoder y learning to rank como temas complementarios de investigación futura.
- [ ] Evaluación: Precision@K, Recall@K, MRR, MAP, nDCG@K y latencia; necesidad de juicios de relevancia comparables y revisión jurídica.

## Preguntas guía
1. ¿Por qué la búsqueda semántica puede encontrar resultados sin coincidencia literal? ¿Cuándo gana la búsqueda léxica?
2. ¿Por qué las puntuaciones de las dos estrategias no son necesariamente comparables? ¿Qué normalizaciones serían apropiadas?
3. ¿Cómo se calcula RRF manualmente? ¿Cómo influyen la constante de fusión y la profundidad de candidatos de cada ranking?
4. ¿Cómo se comporta RRF frente a la fusión ponderada de puntuaciones? ¿Qué necesita ajustar cada alternativa?
5. ¿Cómo manejar números de artículos, menciones de la norma, negaciones y sinónimos jurídicos en español?
6. ¿Cómo medir calidad de recuperación y latencia sin confundirlas con calidad de respuesta generada?
7. ¿Cómo utilizar el feedback voluntario para un futuro reranker sin tratar artículos no evaluados como negativos?

## Bibliografía sugerida

- Manning, C. D., Raghavan, P., y Schütze, H. (2008). [Introduction to Information Retrieval](https://nlp.stanford.edu/IR-book/). Capítulos 6, 8, 11 y 15 como punto de partida para scoring, evaluación, modelos probabilísticos y clasificación/ranking.
- Cormack, G. V., Clarke, C. L. A., y Büttcher, S. (2009). [Reciprocal Rank Fusion outperforms Condorcet and individual Rank Learning Methods](https://doi.org/10.1145/1571941.1572114). SIGIR 2009, pp. 758–759. Artículo original de RRF; [copia de los autores](https://cormack.uwaterloo.ca/cormack/cormacksigir09-rrf.pdf).
- Bruch, S., Gai, S., e Ingber, A. (2024; publicación anticipada en 2023). [An Analysis of Fusion Functions for Hybrid Retrieval](https://doi.org/10.1145/3596512). ACM Transactions on Information Systems, 42(1). [Preprint](https://arxiv.org/abs/2210.11934). Comparar fusión de rankings con combinación convexa de puntuaciones.
- [PostgreSQL: Controlling Text Search](https://www.postgresql.org/docs/current/textsearch-controls.html). Parsing y ranking textual.
- [pgvector: Hybrid Search](https://github.com/pgvector/pgvector#hybrid-search). Integración de búsqueda vectorial y FTS.

## Ejercicios que voy a realizar
- [ ] Analizar tres consultas hipotéticas sobre el corpus inicial del Código Penal boliviano:
  - «¿Qué establece el artículo 11 del Código Penal?» (referencia explícita).
  - «¿Qué es la legítima defensa?» (concepto jurídico).
  - «¿Qué sucede si lastimo a alguien para proteger mi vida?» (lenguaje cotidiano).
- [ ] Formular hipótesis sobre los artículos recuperables con cada estrategia y contrastarlas con textos oficiales y versiones del corpus. No inventar artículos relevantes ni presentar hipótesis como resultados medidos.
- [ ] Construir dos rankings pequeños de ejemplo y calcular RRF a mano con distintos valores de k; repetir con combinación ponderada.
- [ ] Cuando exista un entorno experimental, comparar semántica, léxica e híbrida sobre las mismas consultas y el mismo corpus; distinguir la prueba ilustrativa del benchmark formal.

## Diseño de evaluación propuesto (pendiente de revisión)
Usar el mismo corpus y versiones, consultas de prueba y juicios de relevancia independientes del ranking. Separar consultas usadas para ajustar parámetros de las utilizadas para evaluación. Revisar relevancia con criterio jurídico; el feedback de artículos híbridos expuestos tiene sesgo de selección y no permite por sí solo calcular recall completo ni comparar imparcialmente todas las estrategias. No considerar ausencia de juicio como irrelevancia. Informar métricas por tipo de consulta y tiempos de recuperación, distinguiendo el tiempo compartido del embedding. Registrar métrica vectorial, modelos/versiones, profundidad de candidatos, método de fusión, parámetros y desempate. Mantener top 10 de resultados por estrategia y hasta 5 híbridos de contexto ya acordados; profundidad de candidatos previa a la fusión es una decisión distinta; se propone inicialmente 20 por ranking, sujeto a pruebas. Un benchmark léxico separado puede realizarse fuera del flujo público sin añadir una tercera ejecución persistida en cada consulta del MVP.

## Mi bitácora de investigación (para completar personalmente)

| Fecha | Tema / fuente consultada | Lo que comprendí | Dudas o siguiente paso |
|---|---|---|---|
| Pendiente | | | |

### Mis resultados de ejercicios
Pendientes.

### Mi comparación de algoritmos
| Alternativa | Ventajas observadas | Limitaciones observadas | Evidencia |
|---|---|---|---|
| RRF | Pendiente | | |
| Combinación ponderada | Pendiente | | |

### Mis conclusiones y propuesta
- Algoritmo que recomiendo: pendiente.
- Justificación técnica y bibliográfica: pendiente.
- Parámetros que sugiero probar: pendiente.
- Riesgos, dudas y próximos experimentos: pendiente.

## Criterio de cierre
RRF sin ponderaciones y constante inicial 60 fueron aprobados posteriormente en [ADR-015](../decisions/ADR-015-rrf-hybrid-retrieval.md). La investigación personal sigue pendiente, no bloquea el MVP y podrá fundamentar ajustes o sustitución del algoritmo. Revisar las conclusiones del titular cuando estén disponibles. No se modifican código, esquema físico, configuración efectiva ni modelos de IA mediante esta ruta. No se han realizado experimentos.

## Protocolo experimental formal
El [protocolo de evaluación](02-evaluation-protocol.md) se define por delegación del titular en ADR-051 y ADR-052. No sustituye mis ejercicios, bitácora ni conclusiones personales, que continúan pendientes. No se realizaron experimentos.
