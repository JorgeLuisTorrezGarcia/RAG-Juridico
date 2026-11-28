# ADR-040 — Progreso real de procesamiento de consultas
Estado: aceptado · 2026-11-28.

Decisión: informar al usuario de las etapas reales del procesamiento (búsqueda de artículos, generación y verificación de referencias), con indicador de carga indeterminado y bloqueo temporal del botón de búsqueda. No simular porcentajes o estimaciones temporales. No entregar texto antes de validar. Omitir etapas que no se ejecuten; comunicar reintentos y restaurar la interfaz al finalizar. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: informar durante la inferencia local y reducir solicitudes duplicadas, sin inducir a error sobre el avance real.

Consecuencias: requiere comunicación de estados reales del backend al navegador. Transporte, contrato de eventos, desconexión, tiempos límite y compatibilidad con la ejecución síncrona quedan pendientes de decisión. No se aprueban nuevos endpoints ni cambios de contrato o esquema. Sin implementación ni pruebas.
