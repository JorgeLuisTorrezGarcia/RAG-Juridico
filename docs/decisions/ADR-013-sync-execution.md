# ADR-013 — Ejecución síncrona inicial
Estado: aceptado · 2026-11-28.

Contexto: MVP monolítico modular, inferencia local con Ollama y aprendizaje progresivo. La programación asíncrona puede mejorar la concurrencia de I/O, pero no acelera por sí misma el modelo.

Decisión: endpoints de negocio FastAPI con def, servicios y repositorios síncronos, SQLAlchemy Session y cliente síncrono de Ollama; CLI de ingestión síncrona. FastAPI permite solicitudes concurrentes mediante su pool de hilos. No compartir sesiones entre solicitudes concurrentes. Cerrar sesiones/transacciones de lectura antes de inferencia y persistir después en una transacción corta. Limitar inferencias simultáneas y usar timeouts; definir capacidad y admisión tras pruebas.

Alternativa: async def, AsyncSession y AsyncClient desde el inicio.

Consecuencias: código y depuración más sencillos, pero las esperas ocupan hilos; medir saturación y latencias, proteger capacidad para feedback y revisar async si las mediciones lo justifican. No se han realizado pruebas de carga ni implementado código. Ver [entorno](../architecture/09-development-environment.md).
