# ADR-003 — Ingestión manual y versionada
Estado: aceptado · 2026-11-28.

Contexto: dataset Markdown por norma y artículo, cambios legales ocasionales.

Decisión: CLI manual independiente; extraer metadatos del resumen/carpeta, detectar cambios por hash, generar embeddings necesarios, mantener versiones anteriores. Carga progresiva comenzando con un subconjunto de prueba. Los modos de validación e ingestión y el formato de artículo se detallan en [ADR-016](ADR-016-ingestion-modes.md).

Alternativa descartada: carga web, procesamiento PDF y colas permanentes.

Consecuencias: menor complejidad; controlar contención; la política de bajas manuales se aprobó posteriormente en [ADR-018](ADR-018-article-lifecycle.md). Cambios de modelos y comprobación de vigencia pendientes.
