# Entorno de desarrollo reproducible

Versión 0.1.2 — 2026-11-28. uv, ejecución síncrona y configuración centralizada aprobados; Python objetivo sujeto a pruebas. No se ha inicializado ni instalado el entorno.

## Decisiones

| Elemento | Elección |
|---|---|
| Intérprete | CPython estándar 64 bits, 3.15.2 como objetivo inicial |
| Gestión | uv |
| Metadatos y dependencias | pyproject.toml |
| Versión solicitada del intérprete | .python-version |
| Resolución reproducible | uv.lock |
| Entorno virtual local | .venv |
| Calidad | Ruff y Pytest |

Versionar pyproject.toml, .python-version y uv.lock una vez generados. No versionar .venv, archivos .env reales, secretos ni cachés. Mantener .env.example sin secretos. Ollama ejecutará los modelos fuera del proceso Python; no se prevé instalar PyTorch o Transformers directamente para el MVP.

## Modelo de ejecución aprobado

- Endpoints de negocio FastAPI con def, servicios y repositorios síncronos; SQLAlchemy Session con sesiones de alcance controlado, sin compartir una sesión entre solicitudes concurrentes; cliente síncrono de Ollama y CLI de ingestión síncrona.
- FastAPI ejecuta endpoints def en su pool de hilos. No equivale a atender una sola solicitud a la vez. Evitar llamadas bloqueantes dentro del event loop.
- Separar fases de acceso a PostgreSQL e inferencia: materializar datos necesarios y cerrar transacciones/sesiones antes de llamar a Ollama; abrir otra transacción corta para persistir resultados. No mantener conexiones reservadas durante la espera del modelo.
- Limitar concurrencia de inferencia y configurar timeouts; preservar capacidad para operaciones breves como feedback. Los límites concretos, mecanismo de admisión, tamaño de pool y política de errores se definirán y probarán antes del despliegue.
- Evaluar latencia, saturación de hilos y conexiones y capacidad de Ollama antes de reconsiderar async/await. La asincronía no acelera por sí misma la inferencia local. Ver [ADR-013](../decisions/ADR-013-sync-execution.md).

## Configuración

Pydantic Settings, instancia validada por proceso en core/config.py; variables con prefijo RAG_, .env local no versionado y .env.example sin secretos. Ver [especificación](10-configuration.md). No se ha implementado ni creado un archivo .env real.

## Flujo de aprendizaje y verificación propuesto

1. Instalar uv y comprobar su versión.
2. Comprobar disponibilidad del intérprete objetivo para el equipo; instalar y fijar Python con uv python install y uv python pin.
3. Inicializar el proyecto empaquetado con layout src previamente aprobado, sin sobrescribir docs.
4. Añadir dependencias directas de forma explícita con uv add; Ruff y Pytest como dependencias de desarrollo.
5. Resolver e instalar dependencias conjuntamente y generar uv.lock; verificar imports, arranque mínimo FastAPI y conexión local a PostgreSQL/pgvector y Ollama.
6. Ejecutar las pruebas con uv run pytest y verificaciones Ruff. Reproducir la instalación con uv sync --locked.

Comandos de referencia (no ejecutados):

```sh
uv --version
uv python install 3.15.2
uv python pin 3.15.2
uv run python --version
uv sync --locked
uv run pytest
```

Los dos últimos comandos requieren que existan los archivos del proyecto y las dependencias/pruebas correspondientes. No asumir que uv.lock por sí solo fija las versiones de PostgreSQL, pgvector, Ollama, modelos de IA o recursos externos: registrar también esas versiones y configuración para reproducibilidad experimental. En caso de incompatibilidad comprobada, documentarla y acordar una alternativa estable antes de cambiar el intérprete.

## Referencias

- [Python releases](https://www.python.org/downloads/)
- [uv: Python versions](https://docs.astral.sh/uv/concepts/python-versions/)
- [uv: Locking and syncing](https://docs.astral.sh/uv/concepts/projects/sync/)
- [uv: Project layout](https://docs.astral.sh/uv/concepts/projects/layout/)

Pendientes: versiones de dependencias, backend de empaquetado, configuración Ruff/Pytest, instalación PostgreSQL/pgvector y Ollama, implementación de la configuración aprobada y validación del equipo. Este documento no acredita compatibilidad conjunta.

La instrucción operativa para el agente está en [AGENTS.md](../../AGENTS.md). .gitignore y .env.example están versionados como preparación, sin configurar la computadora del titular. La disponibilidad de Python objetivo, la instalación, el lockfile y las pruebas siguen pendientes.
