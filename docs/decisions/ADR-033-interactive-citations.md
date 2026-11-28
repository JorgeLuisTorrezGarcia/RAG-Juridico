# ADR-033 — Presentación de citas jurídicas interactivas
Estado: aceptado · 2026-11-28.

Decisión: mostrar referencias numéricas clicables junto a las afirmaciones jurídicas; al activarlas, permitir consultar la normativa, artículo, contenido íntegro y enlace oficial de la fuente. Resolver las referencias mediante el backend, usando identificadores verificados y la versión exacta recuperada. No confiar en enlaces generados por el modelo. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Motivo: facilitar la consulta y verificación de fundamentos sin confundir los artículos citados con los demás recuperados. Alternativa: referencias únicamente textuales o lista al final, con menor facilidad de navegación entre afirmación y fuente.

Consecuencias: requiere contrato explícito del mapa de citas, transformación segura de Markdown, acceso a artículos plegados y accesibilidad por teclado. Se propone mostrar [1] para [F1] y abrir el detalle dentro de la misma página; mecanismo visual concreto y medición de exposición pendientes. No se agregan tablas ni endpoints. Sin implementación ni pruebas.
