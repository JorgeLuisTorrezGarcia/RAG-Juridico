# Configuración centralizada
Versión 0.1.2 — 2026-11-28. Diseño aprobado; implementación pendiente.

## Organización
Pydantic Settings en src/rag_juridico/core/config.py. Una instancia validada por proceso, accesible mediante inyección de dependencias o composición; los módulos no leen el entorno directamente. Prefijo RAG_. En desarrollo, .env local excluido de Git; en producción, variables suministradas por el entorno, con prioridad sobre .env. Versionar .env.example sin credenciales. Evitar secretos en logs, errores y representaciones de configuración; SecretStr reduce exposición accidental, no cifra ni sustituye gestión de secretos.

## Plantilla de referencia (.env.example)
Esta plantilla documental no crea ni configura un entorno real.

```dotenv
# APPLICATION
RAG_APP_NAME="RAG Juridico"
RAG_ENVIRONMENT=development
RAG_DEBUG=false
RAG_LOG_LEVEL=INFO

# DATABASE
RAG_DATABASE_URL=

# OLLAMA
RAG_OLLAMA_BASE_URL=http://localhost:11434
RAG_EMBEDDING_MODEL=bge-m3
RAG_GENERATION_MODEL=qwen3:4b
RAG_EMBEDDING_DIMENSIONS=1024

# GENERATION
RAG_GENERATION_TEMPERATURE=0.7
RAG_GENERATION_TOP_P=0.8
RAG_GENERATION_TOP_K=20
RAG_GENERATION_MIN_P=0.0
RAG_GENERATION_NUM_CTX=8192
RAG_GENERATION_NUM_PREDICT=1024
RAG_GENERATION_THINK=false

# RETRIEVAL
RAG_RETRIEVAL_TOP_K=10
RAG_CONTEXT_TOP_K=5
RAG_RRF_K=60
RAG_HYBRID_CANDIDATE_K=20

# CONSULTATION
RAG_PROMPT_VERSION=legal_answer_v1
RAG_MAX_CONCURRENT_GENERATIONS=1
RAG_GENERATION_QUEUE_CAPACITY=3
RAG_GENERATION_QUEUE_TIMEOUT_SECONDS=120
RAG_MAX_INFLIGHT_CONSULTATIONS=8
RAG_MAX_QUESTION_CHARS=2000
RAG_MAX_REQUEST_BODY_BYTES=16384
RAG_SSE_HEARTBEAT_SECONDS=15
RAG_EMBEDDING_TIMEOUT_SECONDS=60
RAG_GENERATION_TIMEOUT_SECONDS=300

# FEEDBACK
RAG_FEEDBACK_TOKEN_TTL_SECONDS=3600
RAG_FEEDBACK_TOKEN_SECRET=

# SECURITY
RAG_QUERY_RATE_PER_MINUTE=3
RAG_QUERY_RATE_PER_HOUR=15
RAG_QUERY_GLOBAL_RATE_PER_MINUTE=12
RAG_QUERY_MAX_INFLIGHT_PER_NETWORK=2
RAG_FEEDBACK_RATE_PER_MINUTE_PER_QUERY=30
RAG_FEEDBACK_RATE_PER_MINUTE_PER_NETWORK=120
RAG_RATE_LIMIT_MAX_NETWORK_KEYS=10000

# PRIVACY
RAG_QUERY_RETENTION_DAYS=90
RAG_OPERATIONAL_LOG_RETENTION_DAYS=14
RAG_BACKUP_RETENTION_DAYS=30

# INGESTION
RAG_CORPUS_PATH=./data/corpus
```

Top K=10 por estrategia, contexto=5 y vigencia de token=3600 segundos son valores iniciales aprobados y configurables. BGE-M3 queda aprobado como modelo inicial y 1024 como dimensión nominal del diseño, pendiente de verificar en Ollama local. Qwen3 4B cuantizado vía Ollama es el modelo generativo inicial aprobado (RAG_GENERATION_MODEL=qwen3:4b); verificar digest, cuantización y parámetros efectivos. Gemini queda fuera del MVP. Los parámetros iniciales de generación de ADR-030 son configurables y deben mapearse explícitamente a Ollama; think es un campo superior de la solicitud, no parte de options. Una generación simultánea es el valor inicial aprobado en ADR-045 (nombre de variable ilustrativo RAG_MAX_CONCURRENT_GENERATIONS, que sustituye la propuesta RAG_MAX_CONCURRENT_CONSULTATIONS para distinguir consulta y generación); ADR-046 y ADR-047 fijan capacidad de cola 3, espera acumulada 120 s, máximo 8 consultas en curso, timeouts de 60/300 s (generación por intento), pregunta de hasta 2000 caracteres, cuerpo 16 KiB y latidos SSE cada 15 s. Son valores iniciales de diseño, no resultados medidos. Ver [diseño de generación](14-generation-model.md). Ver [diseño de embeddings](13-embedding-model.md). RRF sin ponderaciones y constante 60 aprobados; profundidad interna inicial propuesta de 20 por ranking, configurable y pendiente de pruebas. Validar RRF_K > 0 y HYBRID_CANDIDATE_K >= RETRIEVAL_TOP_K. Ver [diseño de recuperación](11-hybrid-retrieval.md). La etiqueta del modelo no garantiza identidad inmutable ni cuantización; registrar identificador o digest y parámetros reales cuando se validen.

## Validación
- URL de base de datos obligatoria para la aplicación, válida y con credenciales protegidas; clave de firma obligatoria, aleatoria y de alta entropía para el proceso web. No valores secretos predeterminados. Definir requisitos por proceso para que ingestión no necesite la clave de feedback.
- top_k > 0 y 1 <= context_top_k <= top_k; TTL, dimensión, timeouts y concurrencia positivos. Los límites máximos operativos se determinarán con pruebas.
- Validar temperature finita y no negativa; top_p en (0,1], min_p en [0,1], top_k positivo y 0 < num_predict < num_ctx para este perfil; think booleano. Verificar margen real de entrada y soporte del modelo con pruebas locales.
- Desactivar debug en producción. Validar configuración al inicio, sin imprimir valores sensibles. Verificar conectividad y compatibilidad real de modelo, dimensión y esquema mediante comprobaciones de infraestructura; no confundir validación de tipos con disponibilidad de servicios.
- Excluir .env real, tokens, cadenas de conexión con credenciales y consultas sin filtrar de Git y logs. No registrar el contenido completo de Settings.

## Trazabilidad
Persistir parámetros no secretos efectivamente utilizados: modelo de embeddings, top_k y configuración de recuperación en retrieval_runs; modelo generativo y versión de prompt en queries; artículos usados como contexto en retrieval_results. Conservar identificadores/versiones de modelos y configuración efectiva necesaria para reproducir el experimento. No modificar registros históricos al cambiar valores de entorno.

Referencias: [Pydantic Settings](https://docs.pydantic.dev/latest/concepts/pydantic_settings/), [Secret types](https://docs.pydantic.dev/latest/api/types/#pydantic.types.SecretStr).

Pendientes: implementación, pruebas, parámetros definitivos de recuperación, implementación de firma/rotación definida, gestión de secretos en producción y límites de concurrencia medidos.

Validar capacidad de cola no negativa, máximo de consultas en curso al menos igual a generaciones simultáneas, límites de tamaño y tiempos positivos. Ver ADR-046 y ADR-047.

ADR-048 a ADR-050: valores positivos, límites y TTL coherentes; clave JWT base64 URL-safe con al menos 32 bytes aleatorios decodificados, sin default. Límite inicial de 10000 claves de red en memoria (rechazar nuevas claves de forma segura al alcanzar capacidad); valores operativos por medir. Retención y purga diaria gestionadas por CLI/planificador local; copias y logs también por infraestructura. Sin secretos reales ni archivo de entorno creado.

La plantilla [.env.example](../../.env.example) ya está versionada sin secretos. No representa valores locales efectivos ni un .env real. Ver [AGENTS.md](../../AGENTS.md) para configuración supervisada.
