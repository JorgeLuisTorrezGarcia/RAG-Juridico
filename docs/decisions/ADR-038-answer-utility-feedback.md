# ADR-038 — Valoración de utilidad de la respuesta
Estado: aceptado · 2026-11-28.

Decisión: al final de la respuesta mostrar «¿Esta respuesta te resultó útil?» con dos opciones neutrales «Sí, fue útil» / «No fue útil», acompañadas de iconos de pulgar arriba y abajo. Guardar automáticamente al seleccionar mediante el PUT de utilidad existente y permitir cambiar la valoración mientras el token sea válido. Reutilizar la confirmación y gestión de errores de ADR-037. Mantener un registro por consulta y participación voluntaria. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: facilitar la participación y medir utilidad percibida de la respuesta independientemente de la relevancia de artículos recuperados.

Consecuencias: una valoración positiva no prueba exactitud jurídica; ausencia de valoración no es negativa. Detalles de accesibilidad, tratamiento de abstenciones y errores en métricas y pruebas pendientes. No se agregan tablas ni endpoints. Sin implementación ni pruebas.
