# ADR-017 — Metadatos de normativa en JSON
Estado: aceptado · 2026-11-28.

Contexto: cada normativa tiene una carpeta con un Markdown por artículo; se requiere identificar la normativa y su fuente oficial sin modificar los artículos existentes.

Decisión: un metadata.json UTF-8 por normativa, validado con Pydantic. Estructura mínima alineada con documents: source_key estable y único, name, type y official_url. Ver [especificación y ejemplo](../architecture/12-ingestion.md). El ejemplo de URL no es una fuente oficial. Ante errores de metadatos, omitir normativa afectada y reportar sin desactivar artículos existentes.

Alternativas: YAML o Markdown de resumen. JSON permite estructura explícita y lectura con biblioteca estándar de Python.

Consecuencias: validación determinista, identidad estable y fuente común a artículos; preservar referencias históricas. El catálogo de tipos y detalles de reconciliación se podrán precisar en implementación. No se han creado archivos de corpus ni implementado código.
