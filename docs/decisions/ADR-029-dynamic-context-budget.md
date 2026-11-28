# ADR-029 — Selección dinámica por presupuesto de tokens
Estado: aceptado · 2026-11-28.

Contexto: el MVP conserva artículos completos como unidad jurídica; cinco fuentes pueden superar la ventana efectiva del LLM local. No confundir límite publicado con capacidad efectiva.

Decisión: contabilizar tokens de entrada y sobrecarga, reservar espacio de generación, recorrer resultados híbridos en orden de ranking y seleccionar hasta cinco artículos completos que quepan. Si uno no cabe, intentar el siguiente sin dividir ni truncar. Registrar cuáles se suministran efectivamente y asignar identificadores solo a esas fuentes. Mantener resultados recuperados para feedback. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Consecuencias: preserva integridad del texto y controla tamaño del prompt, pero puede omitir fuentes mejor clasificadas si son demasiado extensas. Distinguir ausencia de resultados de insuficiencia de presupuesto. Capacidad, reservas, tokenización, margen de reintento y mensajes de error se concretarán mediante pruebas. Sin implementación, mediciones ni nuevas tablas.
