# Registro de decisiones arquitectónicas (ADR)
Cada ADR registra contexto, decisión y consecuencias. Las decisiones aceptadas se sustituyen mediante otro ADR cuando cambien; no se borra el historial.

| ADR | Decisión | Estado |
|---|---|---|
| [001](ADR-001-monolith.md) | Monolito modular | Aceptado |
| [002](ADR-002-retrieval.md) | Doble recuperación y respuesta única | Aceptado; límites actualizados por ADR-007 |
| [003](ADR-003-ingestion.md) | Ingestión manual versionada | Aceptado |
| [004](ADR-004-privacy-feedback.md) | Acceso anónimo, privacidad y feedback | Aceptado |
| [005](ADR-005-local-inference.md) | Inferencia local | Aceptado |
| [006](ADR-006-query-traceability.md) | Estados y versiones de prompt | Aceptado |
| [007](ADR-007-retrieval-limits.md) | Top 10 por estrategia, top 5 de contexto | Aceptado |
| [008](ADR-008-python-project-structure.md) | Organización por funcionalidad y estándares Python | Aceptado |
| [009](ADR-009-public-api.md) | Cuatro endpoints de negocio y token temporal | Aceptado |
| [010](ADR-010-exact-vector-search.md) | Búsqueda vectorial exacta inicial | Aceptado |
| [011](ADR-011-physical-data-model.md) | Diseño físico de las ocho tablas | Aceptado |
| [012](ADR-012-uv-development-environment.md) | uv y entorno reproducible | Aceptado; versión de Python por validar |
| [013](ADR-013-sync-execution.md) | Ejecución síncrona inicial | Aceptado |
| [014](ADR-014-centralized-settings.md) | Configuración centralizada | Aceptado |
| [015](ADR-015-rrf-hybrid-retrieval.md) | Recuperación híbrida mediante RRF | Aceptado; parámetros por evaluar |
| [016](ADR-016-ingestion-modes.md) | Parser y modos de ingestión | Aceptado |
| [017](ADR-017-document-metadata-json.md) | Metadatos de normativa en JSON | Aceptado |
| [018](ADR-018-article-lifecycle.md) | Actualización y bajas manuales de artículos | Aceptado |
| [019](ADR-019-article-level-chunking.md) | Chunking por artículo completo | Aceptado |
| [020](ADR-020-bge-m3-embeddings.md) | BGE-M3 como modelo de embeddings | Aceptado; pruebas locales pendientes |
| [021](ADR-021-qwen3-generation.md) | Qwen3 4B como único LLM inicial | Aceptado; pruebas locales pendientes |
| [022](ADR-022-strict-grounding.md) | Fundamentación jurídica estricta | Aceptado |
| [023](ADR-023-source-identifiers.md) | Citación mediante identificadores temporales de fuentes | Aceptado |
| [024](ADR-024-flexible-answer-structure.md) | Estructura flexible de respuestas jurídicas | Aceptado |
| [025](ADR-025-invalid-citation-retry.md) | Validación de citas y reintento único | Aceptado |
| [026](ADR-026-insufficient-context.md) | Contexto vacío, insuficiente y diferencias entre fuentes | Aceptado |
| [027](ADR-027-prompt-injection-defense.md) | Defensa frente a prompt injection | Aceptado |
| [028](ADR-028-rag-context-structure.md) | Estructura del contexto RAG | Aceptado |
| [029](ADR-029-dynamic-context-budget.md) | Selección dinámica por presupuesto de tokens | Aceptado |
| [030](ADR-030-generation-parameters.md) | Parámetros iniciales de generación Qwen3 | Aceptado |
| [031](ADR-031-context-json.md) | Serialización interna JSON del contexto RAG | Aceptado |
| [032](ADR-032-markdown-output.md) | Salida Markdown y presentación segura | Aceptado |
| [033](ADR-033-interactive-citations.md) | Presentación de citas jurídicas interactivas | Aceptado |
| [034](ADR-034-responsive-citation-detail.md) | Detalle adaptable de citas jurídicas | Aceptado |
| [035](ADR-035-retrieved-article-cards.md) | Presentación de artículos recuperados | Aceptado |
| [036](ADR-036-impressions-and-feedback-invitation.md) | Medición de exposición e invitación a feedback | Aceptado |
| [037](ADR-037-autosave-article-feedback.md) | Guardado automático de valoración de artículos | Aceptado |
| [038](ADR-038-answer-utility-feedback.md) | Valoración de utilidad de la respuesta | Aceptado |
| [039](ADR-039-minimal-search-interface.md) | Interfaz principal de búsqueda minimalista | Aceptado |
| [040](ADR-040-consultation-progress.md) | Progreso real de procesamiento de consultas | Aceptado |
| [041](ADR-041-sse-consultation-progress.md) | Server-Sent Events para progreso de consultas | Aceptado |
| [042](ADR-042-sse-event-types.md) | Tipos de eventos SSE e integración con fetch | Aceptado |
| [043](ADR-043-sse-json-payloads.md) | Organización JSON de datos de eventos SSE | Aceptado |
| [044](ADR-044-sse-disconnection-cancellation.md) | Cancelación de consultas abandonadas y desconexiones SSE | Aceptado |
| [045](ADR-045-generation-concurrency-queue.md) | Cola limitada y concurrencia de generación | Aceptado |
| [046](ADR-046-generation-queue-limits.md) | Límites operativos de cola y generación | Aceptado |
| [047](ADR-047-consultation-api-contract.md) | Contrato de Consultation y eventos SSE | Aceptado |
| [048](ADR-048-security-rate-limiting.md) | Seguridad y protección contra abusos | Aceptado |
| [049](ADR-049-feedback-token-signing.md) | Firma y ciclo de vida del token de feedback | Aceptado |
| [050](ADR-050-privacy-retention.md) | Privacidad, minimización y retención | Aceptado |
| [051](ADR-051-retrieval-evaluation-protocol.md) | Protocolo comparativo de recuperación | Aceptado |
| [052](ADR-052-feedback-research-reranker.md) | Feedback de investigación y futuro reranker | Aceptado |
| [053](ADR-053-mvp-testing-acceptance.md) | Estrategia de pruebas y aceptación del MVP | Aceptado |
