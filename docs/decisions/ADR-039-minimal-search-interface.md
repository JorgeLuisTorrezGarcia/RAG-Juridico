# ADR-039 — Interfaz principal de búsqueda minimalista
Estado: aceptado · 2026-11-28.

Decisión: adoptar una interfaz de buscador jurídico minimalista, con identidad del sistema, campo central de consulta y botón de búsqueda. Presentar resultados como respuesta fundamentada con citas interactivas, valoración de utilidad y tarjetas de artículos recuperados con valoración de relevancia. No incluir cuentas de usuario, barra de conversaciones ni historial público. Mantener el panel de detalle de fuentes acordado, independiente de cualquier historial. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: concentrar la experiencia en la búsqueda jurídica y la investigación, evitando complejidad ajena al MVP de consultas independientes.

Consecuencias: requiere definir identidad visual, organización responsive detallada y estados de búsqueda, carga, abstención y error. No se han decidido marca, logotipo ni colores; no se ha creado maqueta, código ni pruebas. Sin cambios de esquema o API.
