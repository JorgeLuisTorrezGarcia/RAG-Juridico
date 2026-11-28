# Contexto del sistema
Versión 0.1.0 — diseño lógico acordado.

```mermaid
flowchart LR
 U[Usuario anónimo] --> W[Buscador RAG jurídico]
 D[Repositorio de normativa Markdown] --> W
 W --> O[Ollama local]
 W --> P[(PostgreSQL + pgvector)]
 W -. enlaces oficiales .-> G[Gaceta Oficial]
```
El usuario consulta sin cuenta ni historial. El repositorio jurídico es entrada de ingestión manual; la Gaceta es fuente de referencia, no una dependencia de red en cada consulta. El sistema no garantiza vigencia jurídica ni sustituye revisión profesional. El acceso público se habilitará después de resolver seguridad, privacidad y capacidad.

Seguridad y privacidad iniciales definidas en ADR-048 a ADR-050: cuotas, JWT de feedback, minimización y retención. La publicación permanece condicionada a revisión jurídica/ética, aviso y contacto reales, HTTPS y pruebas de seguridad/capacidad.
