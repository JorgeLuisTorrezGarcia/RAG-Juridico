# RAG Jurídico — MVP

**Versión documental:** 0.2.40 · 2026-11-28. Diseño lógico, modelo de datos lógico y físico, diagramas de secuencia y despliegue inicial y estructura de código aprobados; implementación pendiente.

## Objetivo
Buscador web público de normativa boliviana con respuestas fundamentadas en fuentes oficiales. Objetivo experimental: comparar recuperación semántica e híbrida y recopilar etiquetas de relevancia para un futuro reranker. El entrenamiento queda fuera del MVP.

## Alcance acordado
- Consultas independientes, sin cuentas, memoria conversacional ni historial visible o endpoint público de historial.
- Solo Consultation y Feedback exponen endpoints públicos de negocio. Knowledge y Retrieval son internos; Ingestion se ejecuta por CLI. Cuatro endpoints públicos de negocio bajo /api/v1: crear consulta, valorar respuesta, valorar artículo y registrar visualizaciones. Token firmado temporal por consulta, con vigencia inicial configurable de una hora desde su emisión, para autorizar las tres últimas operaciones. No requiere cuentas ni tabla adicional de tokens. La respuesta pública de Consultation contiene identificador, respuesta, resultados híbridos, identificación de los utilizados como contexto y token temporal. Las métricas, puntuaciones, tiempos y resultados semánticos experimentales permanecen internos. Contratos de Feedback aprobados: booleanos estrictos de utilidad y relevancia, lista de identificadores para visualizaciones, cabecera Authorization Bearer y respuesta sin cuerpo en operaciones exitosas; conservar primera visualización y evitar duplicados. Contrato detallado de Consultation y detalles de firma pendientes.
- Una respuesta por consulta; ambas estrategias se ejecutan internamente. Hasta 10 resultados por estrategia (hasta 20 registros totales), hasta 5 artículos híbridos completos como contexto según presupuesto de tokens; primeros 5 resultados visibles inicialmente en tarjetas debajo de la respuesta, hasta 10 híbridos evaluables mediante una invitación visible a revisar y valorar los artículos restantes (texto propuesto: «Revisar y valorar más artículos»); cada tarjeta identifica normativa, número, título opcional, acceso al texto completo y enlace oficial, y permite valorar relevancia. Criterio inicial de impresión aprobado: al menos 50 % de la tarjeta visible durante un segundo continuo mediante IntersectionObserver, sin inferir lectura o valoración. Incentivar feedback voluntario y neutral sin condicionar el acceso a la respuesta. Valores configurables. Recuperación vectorial exacta inicial mediante pgvector, sin índice aproximado HNSW; reconsiderarlo según mediciones de rendimiento y recuperación.
- Feedback voluntario de utilidad de respuesta y relevancia de artículos; guardado automático al seleccionar una valoración de respuesta o artículo y posibilidad de cambiarla mientras el token sea válido. Al final de la respuesta mostrar «¿Esta respuesta te resultó útil?» con opciones «Sí, fue útil» y «No fue útil». Ausencia de valoración no equivale a irrelevancia. Validación experta futura.
- Ingestión manual del repositorio Markdown (carpeta por norma, archivo por artículo, metadata.json con metadatos y URL oficial). Hash para cambios, embeddings de artículos nuevos/modificados, conservación de versiones. La ausencia de archivos no desactiva artículos; las bajas son manuales y explícitas, sin borrado histórico. Corpus progresivo: Código Penal como prueba inicial, después otras normas. La versión activa del dataset no garantiza vigencia jurídica. Aprobados dos modos CLI: validación sin escribir en BD ni generar embeddings, e ingestión incremental de archivos válidos. Parser UTF-8 con número y contenido obligatorios, título opcional e incisos íntegros. Chunking por artículo completo (un embedding por versión); artículos que excedan el límite del modelo se reportan sin truncamiento automático. Ver [diseño de ingestión](architecture/12-ingestion.md).
- Aviso de privacidad y filtrado básico de datos personales mediante expresiones regulares antes de persistir pregunta y respuesta; no guardar originales en logs. No es anonimización garantizada. Revisión, autorización y política de retención pendientes antes de explotación de datos. Límites básicos de solicitudes.

## Stack
Python, FastAPI, Jinja2, Tailwind CSS, JavaScript, SQLAlchemy, Alembic, Pydantic, Pytest, Ruff, PostgreSQL + pgvector, Ollama. Monolito modular, proceso web y script de ingestión independientes. Sin colas, microservicios, React ni frameworks RAG inicialmente. Docker opcional. Modelo de embeddings inicial aprobado: BGE-M3 mediante Ollama, vectores densos de 1024 dimensiones; ver [diseño de embeddings](architecture/13-embedding-model.md). Qwen3 4B cuantizado mediante Ollama es el único modelo generativo inicial aprobado; Gemini queda como candidato de evaluación futura fuera del MVP. Ambos modelos locales requieren pruebas. Ver [diseño de generación](architecture/14-generation-model.md).

Entorno de desarrollo: uv como gestor oficial de Python, dependencias y entorno virtual. Python 3.15.2 es el objetivo inicial sujeto a comprobar compatibilidad conjunta e instalación en el equipo de desarrollo. Usar pyproject.toml, .python-version, uv.lock y .venv.

Modelo de ejecución inicial síncrono: endpoints de negocio con def, servicios y repositorios síncronos, SQLAlchemy Session y cliente síncrono de Ollama. Limitar inferencias simultáneas, configurar tiempos de espera y liberar conexiones de base de datos antes de inferencia. Revisar concurrencia con mediciones.

Configuración centralizada mediante Pydantic Settings en core/config.py, prefijo RAG_, validación al inicio, secretos externos a Git y parámetros experimentales registrados por consulta. Ver [configuración](architecture/10-configuration.md).

## Interfaz principal
Buscador jurídico minimalista aprobado: identidad del sistema, campo central de consulta y botón de búsqueda; después de buscar, respuesta fundamentada con citas interactivas, valoración de utilidad y tarjetas de artículos recuperados con valoración de relevancia. Sin cuentas, barra de conversaciones ni historial público. Véase [ADR-039](decisions/ADR-039-minimal-search-interface.md). Durante el procesamiento, mostrar etapas reales de búsqueda, generación y verificación, con indicador de carga y bloqueo temporal del botón de búsqueda; sin porcentajes o estimaciones inventadas. Véase [ADR-040](decisions/ADR-040-consultation-progress.md). SSE aprobado para comunicar el progreso y entregar la respuesta final validada, sin streaming de tokens sin validar. Véase [ADR-041](decisions/ADR-041-sse-consultation-progress.md). Eventos SSE iniciales searching, generating, validating, retrying, completed y error aprobados; fetch sobre POST de consultas sin nuevos endpoints. Véase [ADR-042](decisions/ADR-042-sse-event-types.md). Identidad visual, payloads detallados, integración síncrona y tratamiento de desconexiones pendientes.

## Prompt jurídico
Fundamentación estricta aprobada: las afirmaciones jurídicas se basan exclusivamente en los artículos suministrados al modelo; reconocer evidencia insuficiente y no completar con conocimiento jurídico del entrenamiento. Ver [diseño del prompt](architecture/15-legal-prompt.md). Citación mediante identificadores temporales F1–F5 asignados y verificados por el backend aprobada; estructura de respuesta flexible, adaptada a cada consulta, aprobada; un único reintento automático ante citas inválidas y descarte de respuesta si persisten, aprobado. Contexto vacío: mensaje predeterminado sin generación; evidencia parcial: responder solo lo sustentado; posibles diferencias entre fuentes: describirlas sin asumir contradicción jurídica ni prevalencia. Protección contra prompt injection en tres niveles aprobada: validación y separación de entradas, instrucciones del sistema, validación de salida y aislamiento del modelo. Sin detector adicional ni listas de palabras prohibidas inicialmente. Estructura del contexto RAG aprobada: identificador temporal, nombre de normativa, número, título opcional y contenido íntegro de cada artículo incluido; métricas y embeddings permanecen en backend. Selección dinámica por presupuesto de tokens aprobada: reservar espacio de respuesta, recorrer ranking híbrido y omitir artículos que no caben sin truncarlos. Parámetros iniciales de Qwen3 aprobados: temperature=0.7, top_p=0.8, top_k=20, min_p=0.0, num_ctx=8192, num_predict=1024 y think=false, configurables con Pydantic Settings. Serialización interna del contexto RAG en JSON aprobada; salida de Qwen3 en Markdown estructurado y flexible, transportada por la API JSON y convertida de forma segura a HTML en la vista. Presentación de citas mediante referencias numéricas clicables que permiten consultar el artículo completo y su enlace oficial aprobada; panel lateral en computadoras y modal en móviles. Validación local, contrato público detallado y otros controles de salida pendientes.

## Trazabilidad
Registrar modelo generativo, versión de prompt, modelo de embeddings, parámetros, rankings, puntuaciones, versiones de artículos, latencias y feedback. Estados de consulta aprobados: COMPLETED y FAILED, persistencia al finalizar o capturar error. Métricas propuestas: Precision@K, Recall@K, nDCG@K y latencias; requieren evaluación adecuada de relevancia de ambas estrategias.

## Investigación personal pendiente

El titular del proyecto realizará la [ruta de investigación sobre recuperación híbrida](research/01-hybrid-retrieval.md): fundamentos, comparación de fusión de rankings, ejercicio con el Código Penal y diseño de evaluación. RRF sin ponderaciones queda aprobado como algoritmo inicial, con constante configurable 60. La investigación personal continúa independientemente y podrá motivar cambios basados en evidencia; no se presume superioridad híbrida. Ver [diseño de recuperación](architecture/11-hybrid-retrieval.md).

## Documentación
- [Contexto](architecture/01-context.md)
- [Módulos](architecture/02-modules.md)
- [Modelo de datos](architecture/03-data-model.md)
- [Secuencias](architecture/04-sequences.md)
- [Despliegue](architecture/05-deployment.md)
- [Estructura del proyecto y estándares Python](architecture/06-project-structure.md)
- [Diseño de API](architecture/07-api-design.md)
- [Entorno de desarrollo](architecture/09-development-environment.md)
- [Configuración centralizada](architecture/10-configuration.md)
- [Recuperación híbrida](architecture/11-hybrid-retrieval.md)
- [Ingestión y validación del corpus](architecture/12-ingestion.md)
- [Modelo de embeddings](architecture/13-embedding-model.md)
- [Modelo generativo](architecture/14-generation-model.md)
- [Prompt jurídico](architecture/15-legal-prompt.md)
- [Investigación personal: recuperación híbrida](research/01-hybrid-retrieval.md)
- [Decisiones](decisions/README.md)
- [Cambios](CHANGELOG.md)

Pendientes: verificar instalación y compatibilidad conjunta del entorno, validar dimensión de embeddings y ejecutar/pruebas de migraciones, validación local de los modelos seleccionados, detalles de API, privacidad/retención, evaluación experta y publicación segura. No se ha implementado el sistema.
