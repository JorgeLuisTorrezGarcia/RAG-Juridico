# ADR-041 — Server-Sent Events para progreso de consultas
Estado: aceptado · 2026-11-28.

¿Qué es SSE? Server-Sent Events permite al servidor enviar eventos de texto progresivamente al navegador mediante una respuesta HTTP abierta (text/event-stream). Es unidireccional: servidor hacia cliente. Puede transportar eventos con datos JSON. Evita el polling periódico y no necesita un canal bidireccional como WebSockets.

Decisión: usar SSE para comunicar etapas reales de búsqueda, generación y verificación, así como el resultado final validado o un estado terminal controlado. No transmitir tokens provisionales, razonamiento interno ni respuestas sin validar. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: informar al usuario durante inferencia local mediante un canal adecuado a la comunicación unidireccional requerida.

Consecuencias: se propone usar fetch con lectura progresiva de la respuesta al POST existente, pues EventSource nativo utiliza GET. Contrato de eventos, compatibilidad con JSON convencional, integración con servicios síncronos, desconexiones, buffering, tiempos límite y pruebas pendientes. No se aprueban nuevos endpoints ni tablas, ni se introduce un framework o cola. Sin implementación ni pruebas.
