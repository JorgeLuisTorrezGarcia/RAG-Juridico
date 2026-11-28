# Despliegue inicial
Versión 0.2.0 — diagrama de despliegue inicial local aprobado; publicación pendiente.

```mermaid
flowchart TD
 B[Navegador] --> W[FastAPI + Jinja2]
 subgraph HOST[Computadora de desarrollo]
 W --> DB[(PostgreSQL + pgvector)]
 W --> O[Ollama]
 I[CLI ingestión manual] --> DB
 I --> O
 end
 D[Dataset Markdown] --> I
```
Tres componentes de infraestructura locales: aplicación web, PostgreSQL y Ollama; CLI ejecutada aparte bajo demanda. Modelos configurables y pendientes de pruebas. No requiere Docker inicialmente. Separar procesos no elimina competencia de CPU, RAM, GPU y DB; limitar lotes y concurrencia, cargar inicialmente antes de publicar. Pendientes: pruebas de capacidad, copias de seguridad, límites de solicitudes, HTTPS y mecanismo de publicación segura. No exponer directamente PostgreSQL ni Ollama a Internet.

ADR-046: desplegar inicialmente un único worker/proceso web para garantizar que la cola FIFO en memoria y límites sean globales para la aplicación. Antes de escalar a múltiples workers, incorporar coordinación global y probar cancelación, latidos, buffering y disponibilidad de feedback. No exponer Ollama ni PostgreSQL directamente.

Publicación: HTTPS, proxy y hosts confiables, sin CORS abierto; CSP y sanitización; deshabilitar Swagger público, restringir roles DB, configurar logs sin cuerpos/tokens/IP y Ollama/BD privados. Cuotas locales y retención 90/14/30 días según ADR-048 a ADR-050. Purga diaria y copias cifradas; probar restauración y reaplicar purgas/supresiones antes de servir. Revisión jurídica/ética y aviso/contacto reales antes de acceso público.

Antes de piloto y publicación aplicar criterios de [ADR-053](../decisions/ADR-053-mvp-testing-acceptance.md) y [plan de pruebas](16-testing-acceptance.md); no publicar sin evidencia, revisión jurídica/ética, carga y cancelación reales, privacidad, seguridad y resolución de defectos críticos/altos.
