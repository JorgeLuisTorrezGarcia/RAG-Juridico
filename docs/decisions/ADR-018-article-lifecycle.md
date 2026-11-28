# ADR-018 — Actualización y bajas manuales de artículos
Estado: aceptado · 2026-11-28.

Contexto: el corpus Markdown puede cambiar por reformas jurídicas, correcciones, cargas parciales o eliminaciones accidentales. Debe preservarse la trazabilidad experimental.

Decisión: detectar automáticamente artículos nuevos y modificados mediante hash, generar embeddings y versionar; omitir artículos sin cambios cuando modelo y parámetros coincidan. No desactivar ni borrar artículos por la mera ausencia del archivo. Las bajas requieren una decisión manual explícita y conservan todas las versiones y referencias históricas. Retrieval excluye las versiones inactivas de consultas nuevas. Ver [diseño de ingestión](../architecture/12-ingestion.md).

Alternativa descartada: desactivación o borrado automático al sincronizar archivos.

Consecuencias: protege frente a pérdidas accidentales; requiere revisión humana y comprobación de fuentes para mantener actualizado el corpus. Advertir ausencias detectables sin confundirlas con derogaciones. Comando de baja, registro de motivo, reconciliación y reactivación explícita son detalles operativos pendientes. No se ha implementado ni ejecutado ninguna baja.
