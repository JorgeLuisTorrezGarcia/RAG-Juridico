# ADR-023 — Citación mediante identificadores temporales de fuentes
Estado: aceptado · 2026-11-28.

Contexto: fundamentación jurídica estricta y necesidad de evitar referencias o enlaces inventados por el LLM. Cada consulta dispone de hasta cinco artículos híbridos como contexto.

Decisión: el backend asigna identificadores temporales F1–F5 únicamente a las fuentes efectivamente suministradas a Qwen3. El modelo cita esos identificadores y el backend verifica su pertenencia al contexto y los relaciona con normativa, artículo, versión y enlace de fuente. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Alternativa descartada: delegar la generación libre de referencias y enlaces oficiales al LLM.

Consecuencias: permite detectar identificadores inexistentes y conservar trazabilidad. No garantiza corrección de la interpretación jurídica ni vigencia. Notación exacta, representación pública, persistencia del mapeo y tratamiento operativo de citas inválidas o ausentes pendientes; se propone orden determinista de fuentes para reproducibilidad. Sin implementación, pruebas ni cambios al esquema físico.
