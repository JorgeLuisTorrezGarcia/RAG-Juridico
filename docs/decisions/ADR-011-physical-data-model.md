# ADR-011 — Diseño físico de datos
Estado: aceptado · 2026-11-28.

Contexto: trasladar el modelo lógico aprobado a PostgreSQL + pgvector, preservar trazabilidad y evitar entidades innecesarias.

Decisión: mantener ocho tablas con los tipos, campos, nulabilidad, restricciones e índices descritos en [modelo de datos](../architecture/03-data-model.md) y [DDL de referencia](../architecture/08-database-schema.sql). Usar BIGINT IDENTITY, UUID para consultas, TIMESTAMPTZ, TEXT, DOUBLE PRECISION, JSONB, VECTOR(1024) provisional. Incorporar source_key, versionar title y source_url, search_vector en español con GIN parcial, embedding_ms y updated_at en feedback. Unicidad de identidades, versiones activas, ejecuciones, resultados y valoraciones. RESTRICT protege conocimiento; CASCADE para dependientes de consultas. Mantener búsqueda vectorial exacta según ADR-010.

Consecuencias: integridad relacional y trazabilidad con ocho tablas. Reglas entre tablas se controlarán en servicios y pruebas, sin triggers adicionales de entrada. Dimensión del vector pendiente de validar; retención, migraciones Alembic y pruebas de SQL pendientes. No se ha ejecutado el DDL. El esquema aprobado no equivale a una base de datos desplegada.
