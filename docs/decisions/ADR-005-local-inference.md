# ADR-005 — Inferencia local
Estado: aceptado · 2026-11-28.

Decisión: Ollama, EmbeddingService y LLMService compartidos, configurables; sin abstracciones multiproveedor innecesarias. BGE-M3 seleccionado posteriormente en [ADR-020](ADR-020-bge-m3-embeddings.md); Qwen3 4B cuantizado se seleccionó posteriormente en [ADR-021](ADR-021-qwen3-generation.md); Gemini se reserva para evaluación futura fuera del MVP. Pruebas locales pendientes.

Alternativa descartada: dependencia inicial de APIs de pago.

Consecuencias: sin tarifa por consulta del proveedor externo, pero costes y límites de equipo local; medir calidad y latencia antes de publicar.
