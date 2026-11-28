# ADR-047 — Contrato de Consultation y eventos SSE
Estado: aceptado por delegación de diseño del titular · 2026-11-28.

Decisión: cerrar contrato de POST /api/v1/consultations con entrada JSON question de 1–2000 caracteres, límite inicial de 16 KiB, salida exclusiva SSE para éxito, siete eventos (se agrega queued), estructuras JSON explícitas para progreso, completed y error, catálogo de errores HTTP y SSE, mapa seguro de citas, latidos y reglas de cancelación. Mantener cuatro endpoints públicos. Corregir éxito HTTP de PUT de feedback a 201 para creación y 204 para modificación/repetición; impresiones 204. Ver [contrato completo](../architecture/07-api-design.md).

Consecuencias: los valores de longitud, latidos y límites son defaults de diseño, sujetos a pruebas. No cambiar esquema físico ni exponer resultados experimentales; no se añaden endpoints. Formato/firma del token, políticas de protección contra abuso y retención, detalles de implementación del adaptador, validación semántica y pruebas siguen pendientes. Sin implementación.
