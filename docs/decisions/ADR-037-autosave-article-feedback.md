# ADR-037 — Guardado automático de valoración de artículos
Estado: aceptado · 2026-11-28.

Decisión: guardar la valoración voluntaria de relevancia automáticamente al seleccionar «Relevante» o «No relevante», sin botón de envío adicional. Permitir cambiarla mientras el token de feedback sea válido mediante el PUT existente. Mantener un único registro por resultado y no confundir ausencia de valoración con irrelevancia. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: reducir pasos y facilitar participación sin forzar valoraciones.

Consecuencias: se propone confirmar el guardado solo después del éxito del servidor, informar de errores, conservar la última valoración confirmada y evitar concurrencia para el mismo resultado. No implica guardar historial de cambios ni habilitar eliminación de feedback. Los mensajes, accesibilidad, tratamiento de errores e interfaz de utilidad de respuesta quedan pendientes. No se agregan tablas ni endpoints. Sin implementación ni pruebas.
