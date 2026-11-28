# ADR-009 — API pública del MVP
Estado: aceptado · 2026-11-28.

Contexto: permitir consultas y feedback voluntario sin cuentas, limitando la superficie pública.

Decisión: cuatro operaciones públicas de negocio bajo /api/v1: POST consultations, PUT feedback de respuesta, PUT feedback de artículo y POST impressions. Devolver los resultados híbridos en la respuesta inicial; proteger valoraciones y visualizaciones con token temporal vinculado a la consulta. Ver [diseño de API](../architecture/07-api-design.md).

Alternativas descartadas inicialmente: exponer recuperación directa, historial público y endpoint adicional para desplegar artículos.

Consecuencias: API pequeña, necesidad de validar pertenencia de resultados y proteger el token; contrato detallado de Consultation y controles concretos pendientes. Se aprueban los contratos de Feedback documentados en 07-api-design.md: booleanos, lista de resultados visibles, cabecera Bearer, sin duplicados y conservación de primera visualización; revisar semántica HTTP del primer PUT antes de implementar. Se aprueba el token firmado con duración inicial configurable de una hora desde su emisión, sin tabla adicional de tokens; verificar firma, vencimiento y consulta asociada. No hay código de implementación todavía.
