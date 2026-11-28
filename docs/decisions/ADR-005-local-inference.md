# ADR-005 — Inferencia local
Estado: aceptado · 2026-11-28.

Decisión: Ollama, EmbeddingService y LLMService compartidos, configurables; sin abstracciones multiproveedor innecesarias. Modelos candidatos BGE-M3 y Qwen3 4B Q4 pendientes de pruebas.

Alternativa descartada: dependencia inicial de APIs de pago.

Consecuencias: sin tarifa por consulta del proveedor externo, pero costes y límites de equipo local; medir calidad y latencia antes de publicar.
