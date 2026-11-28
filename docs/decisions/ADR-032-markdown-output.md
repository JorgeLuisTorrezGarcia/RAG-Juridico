# ADR-032 — Salida Markdown y presentación segura
Estado: aceptado · 2026-11-28.

Decisión: Qwen3 genera una respuesta en Markdown estructurado y flexible, que Consultation valida y transporta como texto en la API JSON. La interfaz Jinja2/Tailwind/JavaScript la convierte de forma segura a HTML legible. Mantener citación verificada, fundamentación estricta y limitaciones explícitas; no imponer encabezados en consultas simples. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Alternativas: texto plano (menos estructura), HTML generado por el modelo (mayor superficie de riesgo), objeto JSON de salida del modelo (estructura rígida innecesaria para esta presentación). JSON permanece como contexto de entrada y transporte HTTP.

Consecuencias: Markdown facilita la lectura, pero requiere deshabilitar HTML crudo, sanitizar el resultado y resolver citas y enlaces desde datos confiables. Se propone almacenar el Markdown filtrado en el campo de respuesta existente. Biblioteca, representación pública de citas y validación de salida incompleta pendientes. Sin implementación ni pruebas.
