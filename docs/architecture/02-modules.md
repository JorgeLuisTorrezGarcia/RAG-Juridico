# Módulos y responsabilidades
Versión 0.1.0 — diseño lógico acordado.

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
| Ingestion | Markdown, metadatos, hashes, embeddings y actualización mediante Knowledge | No atiende consultas |
| Retrieval | Recuperación semántica/híbrida, rankings y ejecuciones | No genera respuestas |
| Consultation | Coordina búsqueda, contexto, generación y registro | No administra corpus |
| Feedback | Valoración de respuesta y relevancia de artículos | No entrena modelos |

Servicios compartidos sencillos: EmbeddingService, LLMService, PrivacyFilter. Un repositorio, paquetes Python, proceso web y CLI separados; sin microservicios ni abstracciones genéricas prematuras. Los límites de acceso a persistencia y estructura física se detallarán al implementar.
