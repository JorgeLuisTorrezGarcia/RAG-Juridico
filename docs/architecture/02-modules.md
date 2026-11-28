# Módulos y responsabilidades
Versión 0.1.2 — diseño lógico, límites de acceso público y modos de ingestión aprobados.

```mermaid
flowchart TD
 W[Interfaz web] --> C[Consultation]
 W --> F[Feedback]
 C --> R[Retrieval]
 R --> K[Knowledge]
 I[Ingestion CLI] --> K
 I --> E[EmbeddingService]
 R --> E
 C --> L[LLMService]
 C --> P[PrivacyFilter]
 E --> O[Ollama]
 L --> O
 K --> DB[(PostgreSQL + pgvector)]
 R --> DB
 C --> DB
 F --> DB
```
| Módulo | Responsabilidad | Límite |
|---|---|---|
| Knowledge | Normas, artículos, versiones | No genera respuestas |
| Ingestion | Validación de Markdown y metadatos; ingestión incremental por hashes, embeddings y actualización mediante Knowledge | No atiende consultas |
| Retrieval | Recuperación semántica/híbrida, rankings y ejecuciones | No genera respuestas |
| Consultation | Coordina búsqueda, contexto, generación y registro | No administra corpus |
| Feedback | Valoración de respuesta y relevancia de artículos | No entrena modelos |

## Límites de acceso aprobados

| Módulo | Acceso |
|---|---|
| Knowledge | Interno |
| Ingestion | CLI manual: validación e ingestión |
| Retrieval | Interno |
| Consultation | API pública de negocio |
| Feedback | API pública de negocio |

La interfaz web es pública; rutas de infraestructura y documentación OpenAPI se decidirán por separado. No habrá endpoints públicos de administración, recuperación directa o historial. Las cuatro operaciones públicas están aprobadas en [07-api-design.md](07-api-design.md); los esquemas JSON y detalles de autorización siguen pendientes.

Servicios compartidos sencillos: EmbeddingService, LLMService, PrivacyFilter. Un repositorio, paquetes Python, proceso web y CLI separados; sin microservicios ni abstracciones genéricas prematuras. La estructura de código por funcionalidad y capas internas está aprobada en [06-project-structure.md](06-project-structure.md). Los módulos colaboran preferentemente mediante servicios; los routers delegan la lógica y los repositorios no dependen de FastAPI. Los detalles transaccionales se definirán al implementar. Ver [diseño de ingestión](12-ingestion.md).
