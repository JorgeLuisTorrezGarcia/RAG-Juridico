# ADR-034 — Detalle adaptable de citas jurídicas
Estado: aceptado · 2026-11-28.

Decisión: al pulsar una cita, mostrar el artículo íntegro y enlace oficial en un panel lateral en computadoras y una ventana modal en móviles. Mantener la respuesta y posición de lectura; reutilizar los resultados ya entregados por Consultation. Usar Jinja2, Tailwind CSS y JavaScript sin otro framework. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: facilitar lectura de artículos largos y conservar contexto de la respuesta. Alternativas: popover junto a la cita o un único modal para todos los dispositivos.

Consecuencias: requiere comportamiento responsive, gestión accesible del foco, desplazamiento de artículos largos y renderizado seguro. Dimensiones, punto de corte, comportamiento de tabletas y medición de exposición pendientes. No se agregan endpoints ni tablas. Sin implementación ni pruebas.
