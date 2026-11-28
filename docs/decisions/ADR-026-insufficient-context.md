# ADR-026 — Contexto vacío, insuficiente y diferencias entre fuentes
Estado: aceptado · 2026-11-28.

Contexto: la recuperación no garantiza evidencia suficiente ni que los textos recuperados tengan el mismo ámbito jurídico. El LLM no puede determinar de forma fiable si diferencias textuales constituyen contradicciones normativas reales.

Decisión: ante recuperación exitosa sin contexto, devolver mensaje predeterminado sin llamar al LLM; ante evidencia parcial, responder únicamente lo sustentado y reconocer limitaciones. Si se identifican diferencias relevantes, describirlas y citar las fuentes, sin asumir contradicción jurídica ni resolver prevalencia. No implementar un detector especializado de contradicciones en el MVP. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Consecuencias: reduce inferencia innecesaria y evita aparentar certeza; la detección de diferencias sigue siendo falible. No confundir fallos técnicos con ausencia de evidencia. Texto exacto, estados, métricas y contrato HTTP por concretar; se propone distinguir abstención exitosa de fallo técnico. Sin implementación ni pruebas.
