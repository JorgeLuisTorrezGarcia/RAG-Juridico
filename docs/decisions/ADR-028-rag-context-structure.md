# ADR-028 — Estructura del contexto RAG
Estado: aceptado · 2026-11-28.

Contexto: Qwen3 requiere fuentes jurídicas suficientes para fundamentar respuestas, mientras el backend conserva datos experimentales y referencias oficiales para trazabilidad.

Decisión: suministrar por cada artículo incluido únicamente identificador temporal, nombre de normativa, número, título opcional y contenido íntegro. No suministrar embeddings, puntuaciones de recuperación ni métricas experimentales. Mantener hasta cinco artículos híbridos sujetos a presupuesto efectivo; resolver citas y enlaces mediante el backend. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Consecuencias: contexto más enfocado y separación de responsabilidades. La serialización concreta (JSON ilustrativo), delimitación, presupuesto de tokens y política de selección cuando no cabe un artículo quedan pendientes. Sin implementación, pruebas ni cambios al esquema o API.
