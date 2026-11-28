# ADR-003 — Ingestión manual y versionada
Estado: aceptado · 2026-11-28.

Contexto: dataset Markdown por norma y artículo, cambios legales ocasionales.

Decisión: CLI manual independiente; extraer metadatos del resumen/carpeta, detectar cambios por hash, generar embeddings necesarios, mantener versiones anteriores. Carga progresiva comenzando con un subconjunto de prueba. Los modos de validación e ingestión y el formato de artículo se detallan en [ADR-016](ADR-016-ingestion-modes.md).

Alternativa descartada: carga web, procesamiento PDF y colas permanentes.

Consecuencias: menor complejidad; controlar contención y definir manejo de eliminaciones, cambios de modelos y vigencia.
