# ADR-021 — Qwen3 4B como único LLM inicial
Estado: aceptado · 2026-11-28.

Contexto: seleccionar un generador para el buscador jurídico anónimo manteniendo privacidad, simplicidad y comparabilidad de la recuperación. El titular consideró Qwen3 local y Gemini vía Google AI Studio.

Decisión: Qwen3 4B cuantizado mediante Ollama como único generador del MVP. Q4_K_M es variante inicial recomendada, a confirmar en la instalación. Gemini permanece como candidato futuro de evaluación, sin API externa, selector ni fallback en el MVP. Mantener LLMService como punto de integración y modelo generativo fijo en la comparación de recuperación. Ver [especificación](../architecture/14-generation-model.md).

Consecuencias: evita enviar consultas a un proveedor externo durante generación y reduce complejidad; la inferencia local tiene costes de recursos y límites de concurrencia. La calidad jurídica, contexto efectivo, latencias y consumo deben medirse. Evaluar Gemini solo con datos sintéticos o no identificables y autorizados, previa revisión de condiciones vigentes. No se ha instalado, ejecutado ni probado el modelo desde esta conversación.
