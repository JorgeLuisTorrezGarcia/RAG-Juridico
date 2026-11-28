# ADR-008 — Estructura Python por funcionalidad
Estado: aceptado · 2026-11-28.

Contexto: implementar el monolito modular FastAPI con convenciones profesionales y complejidad proporcional al MVP.

Decisión: layout src/rag_juridico, cinco módulos de negocio con capas internas según necesidad, infraestructura compartida, web y prompts separados, migraciones y pruebas fuera del paquete. Adoptar PEP 8, type hints, Ruff, Pytest, pyproject.toml y entorno virtual. Consultar [estructura aprobada](../architecture/06-project-structure.md).

Alternativas descartadas inicialmente: capas globales por tipo, arquitectura hexagonal completa, CQRS, buses de eventos y repositorios genéricos.

Consecuencias: límites más visibles, código comprobable y mantenible; requiere disciplina en dependencias. La versión de Python, configuración concreta de herramientas, diseño HTTP y transacciones quedan pendientes. No implica implementación inmediata.
