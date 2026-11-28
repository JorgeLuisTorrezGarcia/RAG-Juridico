# Estructura del proyecto y estándares Python

Versión 0.1.2 — aprobada el 2026-11-28. Estructura objetivo; no representa archivos de implementación existentes.

## Organización

```text
rag-juridico/
├── docs/
├── migrations/
├── tests/
│   ├── conftest.py
│   ├── unit/
│   ├── integration/
│   └── e2e/
├── src/
│   └── rag_juridico/
│       ├── __init__.py
│       ├── main.py
│       ├── modules/
│       │   ├── __init__.py
│       │   ├── knowledge/
│       │   │   ├── __init__.py
│       │   │   ├── models.py
│       │   │   ├── schemas.py
│       │   │   ├── repository.py
│       │   │   └── service.py
│       │   ├── ingestion/
│       │   │   ├── __init__.py
│       │   │   ├── cli.py
│       │   │   ├── parser.py
│       │   │   └── service.py
│       │   ├── retrieval/
│       │   │   ├── __init__.py
│       │   │   ├── models.py
│       │   │   ├── schemas.py
│       │   │   ├── repository.py
│       │   │   ├── semantic.py
│       │   │   ├── hybrid.py
│       │   │   └── service.py
│       │   ├── consultation/
│       │   │   ├── __init__.py
│       │   │   ├── router.py
│       │   │   ├── models.py
│       │   │   ├── schemas.py
│       │   │   ├── repository.py
│       │   │   └── service.py
│       │   └── feedback/
│       │       ├── __init__.py
│       │       ├── router.py
│       │       ├── models.py
│       │       ├── schemas.py
│       │       ├── repository.py
│       │       └── service.py
│       ├── core/
│       │   ├── __init__.py
│       │   ├── config.py
│       │   ├── logging.py
│       │   ├── exceptions.py
│       │   └── privacy.py
│       ├── infrastructure/
│       │   ├── __init__.py
│       │   ├── database/
│       │   │   ├── __init__.py
│       │   │   ├── base.py
│       │   │   └── session.py
│       │   └── ai/
│       │       ├── __init__.py
│       │       ├── ollama_client.py
│       │       ├── embeddings.py
│       │       └── generation.py
│       ├── prompts/
│       │   └── legal_answer_v1.txt
│       └── web/
│           ├── __init__.py
│           ├── router.py
│           ├── templates/
│           │   ├── base.html
│           │   └── index.html
│           └── static/
│               ├── css/
│               └── js/
├── pyproject.toml
├── uv.lock
├── .python-version
├── alembic.ini
├── .env.example
├── .gitignore
└── README.md
```

Los nombres de archivos son la estructura objetivo inicial; se crean cuando aporten funcionalidad, no por obligación de simetría. El archivo main.py compone la aplicación FastAPI e incluye los routers. web/ contiene la presentación Jinja2 y recursos estáticos. Los prompts se versionan de forma inmutable para conservar trazabilidad.

## Responsabilidades y dependencias

| Archivo | Responsabilidad |
|---|---|
| router.py | Endpoints y delegación a servicios mediante APIRouter e inyección de dependencias. |
| schemas.py | Contratos y validación Pydantic. |
| service.py | Lógica y coordinación del módulo. |
| repository.py | Acceso a persistencia, independiente de FastAPI. |
| models.py | Modelos ORM SQLAlchemy. |
| cli.py | Entrada manual para ingestión. |
| parser.py | Lectura de Markdown y metadatos. |
| semantic.py / hybrid.py | Estrategias de recuperación. |

```mermaid
flowchart TD
 U[Usuario] --> R[Router]
 R --> S[Service]
 S --> RP[Repository]
 RP --> M[Modelos SQLAlchemy]
 M --> DB[(PostgreSQL)]
 P[Esquemas Pydantic] --- R
 S --> AI[Servicios de IA]
 AI --> O[Ollama]
```

Los routers no contienen lógica de negocio. Los módulos colaboran preferentemente mediante sus servicios, no mediante acceso directo a repositorios ajenos. Los componentes compartidos de privacidad, embeddings y generación no son módulos de negocio. No introducir CQRS, buses de eventos, repositorios genéricos ni arquitectura hexagonal completa en el MVP.

## Modelo de ejecución

Endpoints de negocio, servicios, repositorios, clientes de IA y CLI de ingestión síncronos inicialmente. Usar SQLAlchemy Session y cliente síncrono de Ollama; no compartir sesiones entre solicitudes concurrentes ni retener conexiones durante inferencia. Ver [ADR-013](../decisions/ADR-013-sync-execution.md).

## Convenciones y calidad

- PEP 8: snake_case en funciones, variables y archivos; CapWords/PascalCase en clases; UPPER_SNAKE_CASE en constantes; paquetes en minúsculas.
- Type hints en interfaces, parámetros y retornos cuando corresponda.
- Ruff para lint y formateo; Pytest para pruebas. Los ajustes específicos se decidirán al configurar el entorno.
- pyproject.toml para metadatos, dependencias y configuración de herramientas; uv como gestor oficial, uv.lock versionado, .python-version para fijar el intérprete y entorno virtual .venv aislado no versionado. Python 3.15.2 es el objetivo inicial sujeto a pruebas de compatibilidad. Ver [entorno de desarrollo](09-development-environment.md).
- Alembic para migraciones fuera del paquete; configuración y secretos externos al código; .env.example sin secretos.
- Pruebas unitarias para lógica aislada (privacidad, parser, estrategias); de integración para persistencia e infraestructura (knowledge, ingestion, retrieval); de extremo a extremo para consultas y feedback.
- No publicar consultas de usuarios, archivos de entorno reales ni datos sensibles en GitHub.

## Referencias

- [PEP 8](https://peps.python.org/pep-0008/)
- [FastAPI: Bigger Applications](https://fastapi.tiangolo.com/tutorial/bigger-applications/)
- [Pytest: Good Integration Practices](https://docs.pytest.org/en/stable/explanation/goodpractices.html)

Pendiente: validar la versión de Python y resolver/instalar dependencias conjuntamente, configuración concreta de Ruff/Pytest, contratos HTTP, sesiones y transacciones, empaquetado de recursos y migraciones SQL. Este documento no fija todavía esos detalles.

ADR-053: estrategia de cinco niveles y aceptación documentada en [plan de pruebas](16-testing-acceptance.md). Pytest para lógica crítica, integración aislada y smoke con modelos reales; pruebas manuales, carga/seguridad y piloto jurídico. Configuración de marcadores y CI pendiente.
