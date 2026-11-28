# ADR-024 — Estructura flexible de respuestas jurídicas
Estado: aceptado · 2026-11-28.

Contexto: las consultas jurídicas varían en complejidad; una plantilla rígida puede introducir redundancia en preguntas simples y limitar explicaciones complejas.

Decisión: adaptar estructura y extensión a cada consulta, con respuesta directa, fundamento, limitaciones y fuentes según necesidad. No imponer cuatro encabezados. Mantener fundamentación exclusiva en el contexto efectivamente enviado, citas mediante identificadores verificados y reconocimiento explícito de evidencia insuficiente. Las referencias y enlaces oficiales se resuelven mediante el backend. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Alternativa descartada: plantilla fija de secciones obligatorias para todas las respuestas.

Consecuencias: favorece claridad y concisión; requiere evaluar consistencia, cobertura de citas y manejo de incertidumbre. Representación pública y políticas de validación de salida pendientes. Sin cambios al esquema ni al contrato API, sin implementación ni pruebas.
