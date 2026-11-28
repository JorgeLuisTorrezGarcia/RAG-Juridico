# ADR-009 — API pública del MVP
Estado: aceptado · 2026-11-28.

Contexto: permitir consultas y feedback voluntario sin cuentas, limitando la superficie pública.

Decisión: cuatro operaciones públicas de negocio bajo /api/v1: POST consultations, PUT feedback de respuesta, PUT feedback de artículo y POST impressions. Devolver los resultados híbridos en la respuesta inicial; proteger valoraciones y visualizaciones con token temporal vinculado a la consulta. Ver [diseño de API](../architecture/07-api-design.md).

Alternativas descartadas inicialmente: exponer recuperación directa, historial público y endpoint adicional para desplegar artículos.

Consecuencias: API pequeña, necesidad de validar pertenencia de resultados y proteger el token; contratos JSON, expiración y controles concretos pendientes. No hay código de implementación todavía.
