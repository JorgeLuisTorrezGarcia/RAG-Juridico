# ADR-001 — Monolito modular
Estado: aceptado · 2026-11-28.

Contexto: MVP pequeño, mantenible y experimental.

Decisión: Python/FastAPI, Jinja2/Tailwind, PostgreSQL + pgvector, módulos por funcionalidad. Un repositorio y base de datos, web y CLI de ingestión separados. Sin microservicios ni colas inicialmente.

Alternativa descartada: frontend/backend separados y servicios distribuidos desde el inicio.

Consecuencias: despliegue sencillo, recursos compartidos y necesidad de medir contención.
