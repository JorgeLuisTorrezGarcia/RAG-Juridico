# ADR-016 — Parser y modos de ingestión
Estado: aceptado · 2026-11-28.

Contexto: el titular dispone de un Markdown por artículo, normalmente con número y subtítulo entre paréntesis, seguido de todo el texto. No se ha confirmado la estructura de todos los archivos.

Decisión: mantener número y contenido obligatorios, título opcional (NULL), UTF-8 e incisos íntegros. Dos modos CLI: validación estructural e informe sin escribir en BD ni generar embeddings; ingestión incremental de archivos válidos con detección de cambios y versionamiento. Registrar errores y continuar cuando sea seguro. Ver [especificación](../architecture/12-ingestion.md).

Consecuencias: detectar inconsistencias antes de cargar datos, sin exigir revisión manual completa ni alterar los originales. Los casos ambiguos se revisarán; no se certifica vigencia jurídica. Formato de metadatos definido posteriormente en [ADR-017](ADR-017-document-metadata-json.md); política de bajas definida posteriormente en [ADR-018](ADR-018-article-lifecycle.md); artículos largos y pruebas del corpus pendientes. Sin implementación.
