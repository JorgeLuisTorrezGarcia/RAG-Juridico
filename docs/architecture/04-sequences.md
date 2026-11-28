# Flujos principales
Versión 0.1.0 — propuesta de secuencias de alto nivel basada en el alcance acordado.

```mermaid
sequenceDiagram
 actor U as Usuario
 participant C as Consultation
 participant R as Retrieval
 participant O as Ollama
 participant DB as PostgreSQL
 participant F as Feedback
 U->>C: Consulta independiente
 C->>R: Recuperar artículos
 R->>O: Embedding de consulta (una vez)
 R->>DB: Búsqueda semántica y textual
 R-->>C: Top 20 semántico y top 20 híbrido
 C->>O: Generar con top 5 híbrido
 O-->>C: Respuesta
 C->>DB: Persistir consulta filtrada y trazabilidad
 C-->>U: Respuesta y 5 artículos, desplegable hasta 20
 opt Feedback voluntario
 U->>F: Valoración de respuesta o artículo
 F->>DB: Registrar valoración
 end
```

```mermaid
flowchart TD
 A[Actualizar repositorio jurídico] --> B[Ejecutar CLI manual]
 B --> C[Leer Markdown y metadatos]
 C --> D{Nuevo o modificado?}
 D -->|No| E[Omitir]
 D -->|Sí| F[Generar embedding]
 F --> G[Guardar versión y activar]
 G --> H[Conservar histórico]
```
Pendiente: detalle de errores, transacciones, filtrado de datos y autorización de feedback. Ejecutar el primer lote antes de publicar, y limitar concurrencia y tamaño de lotes en actualizaciones.
