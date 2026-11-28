# ADR-035 — Presentación de artículos recuperados
Estado: aceptado · 2026-11-28.

Decisión: mostrar debajo de la respuesta jurídica tarjetas individuales ordenadas por ranking híbrido, inicialmente hasta cinco; el botón «Ver más artículos» despliega los restantes hasta diez en el perfil inicial. Incluir normativa, número de artículo, título opcional, acceso al texto completo, enlace oficial y valoración voluntaria de relevancia. Distinguir fuentes citadas y utilizadas como contexto de otros resultados. Ver [diseño de presentación](../architecture/15-legal-prompt.md).

Motivo: facilitar la lectura y recoger feedback de los resultados recuperados sin exponer métricas experimentales ni realizar otra recuperación. Conservar el orden original, aun cuando el presupuesto de tokens afecte la selección de contexto.

Consecuencias: reutilizar los resultados entregados por Consultation. Se propone reutilizar el panel/modal de detalle. No confundir entrega o despliegue con exposición efectiva; no evaluar automáticamente resultados sin feedback. Etiquetas visuales, medición, accesibilidad y contrato JSON detallado quedan pendientes. No se agregan tablas ni endpoints. Sin implementación ni pruebas.
