# ADR-022 — Fundamentación jurídica estricta
Estado: aceptado · 2026-11-28.

Contexto: el MVP genera respuestas sobre normativa boliviana con Qwen3 y artículos recuperados. Los conocimientos jurídicos del entrenamiento pueden ser incorrectos, no actuales o no verificables.

Decisión: exigir que las afirmaciones jurídicas se fundamenten exclusivamente en los artículos efectivamente suministrados al LLM. Reconocer explícitamente evidencia insuficiente y no completar lagunas con conocimiento jurídico del entrenamiento; no inventar fuentes. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Alternativa descartada: responder con conocimientos jurídicos internos sin respaldo en el contexto.

Consecuencias: favorece trazabilidad, puede reducir cobertura de respuestas cuando el corpus es incompleto y requiere evaluar fidelidad y abstención. El prompt no garantiza cumplimiento; formato de citas, verificación de referencias, construcción de contexto y salida permanecen pendientes. Sin implementación ni pruebas.
