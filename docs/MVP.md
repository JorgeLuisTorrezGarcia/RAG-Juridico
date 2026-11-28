# RAG Jurídico — MVP

**Versión documental:** 0.1.0 · 2026-11-28. Diseño lógico acordado; implementación pendiente.

## Objetivo
Buscador web público de normativa boliviana con respuestas fundamentadas en fuentes oficiales. Objetivo experimental: comparar recuperación semántica e híbrida y recopilar etiquetas de relevancia para un futuro reranker. El entrenamiento queda fuera del MVP.

## Alcance acordado
- Consultas independientes, sin cuentas, memoria conversacional ni historial visible o endpoint público de historial.
- Una respuesta por consulta; ambas estrategias se ejecutan internamente. Hasta 20 resultados por estrategia, top 5 híbrido como contexto, hasta 20 híbridos evaluables mediante desplegable. Valores configurables.
- Feedback voluntario de utilidad de respuesta y relevancia de artículos; ausencia de valoración no equivale a irrelevancia. Validación experta futura.
- Ingestión manual del repositorio Markdown (carpeta por norma, archivo por artículo, resumen con metadatos y URL oficial). Hash para cambios, embeddings de artículos nuevos/modificados, conservación de versiones. Corpus progresivo: Código Penal como prueba inicial, después otras normas. La versión activa del dataset no garantiza vigencia jurídica.
- Aviso de privacidad y filtrado básico de datos personales mediante expresiones regulares antes de persistir pregunta y respuesta; no guardar originales en logs. No es anonimización garantizada. Revisión, autorización y política de retención pendientes antes de explotación de datos. Límites básicos de solicitudes.

## Stack
Python, FastAPI, Jinja2, Tailwind CSS, JavaScript, SQLAlchemy, Alembic, Pydantic, Pytest, PostgreSQL + pgvector, Ollama. Monolito modular, proceso web y script de ingestión independientes. Sin colas, microservicios, React ni frameworks RAG inicialmente. Docker opcional. Modelos candidatos: BGE-M3 y Qwen3 4B Q4 (pendientes de pruebas).

## Trazabilidad
Registrar modelo generativo, versión de prompt, modelo de embeddings, parámetros, rankings, puntuaciones, versiones de artículos, latencias y feedback. Estados de consulta aprobados: COMPLETED y FAILED, persistencia al finalizar o capturar error. Métricas propuestas: Precision@K, Recall@K, nDCG@K y latencias; requieren evaluación adecuada de relevancia de ambas estrategias.

## Documentación
- [Contexto](architecture/01-context.md)
- [Módulos](architecture/02-modules.md)
- [Modelo de datos](architecture/03-data-model.md)
- [Secuencias](architecture/04-sequences.md)
- [Despliegue](architecture/05-deployment.md)
- [Decisiones](decisions/README.md)
- [Cambios](CHANGELOG.md)

Pendientes: revisión detallada del esquema, índices y restricciones, modelos definitivos, API, estructura de código, privacidad/retención, evaluación experta y publicación segura. No se ha implementado el sistema.
