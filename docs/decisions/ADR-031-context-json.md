# ADR-031 — Serialización interna JSON del contexto RAG
Estado: aceptado · 2026-11-28.

Decisión: representar las fuentes jurídicas suministradas a Qwen3 como JSON, conservando los campos aprobados en ADR-028 y el presupuesto dinámico de ADR-029. Usar un serializador de Python, no concatenación de cadenas; separar instrucciones de sistema de los datos de pregunta y fuentes. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Motivo: estructura explícita, fácil construcción y comprobación, con campos inequívocos. Alternativas: texto plano, Markdown y XML. JSON no garantiza resistencia a inyecciones ni fidelidad jurídica.

Alcance: formato interno de entrada del LLM; no obliga a generar JSON como respuesta del modelo. La API FastAPI tiene su propio contrato JSON, mientras la interfaz Jinja2/Tailwind/JavaScript presenta HTML legible. Los identificadores, enlaces y resultados deben verificarse en backend. Formato de salida, contrato público detallado y presentación visual de citas siguen pendientes; no se aprueban nuevos campos de API en este ADR. No se ha implementado ni probado.
