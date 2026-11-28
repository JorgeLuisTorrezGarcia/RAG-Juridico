# AGENTS.md — Instrucción para implementación supervisada de RAG Jurídico

## Rol y objetivo
Actúa como agente de programación especializado en Python, FastAPI, PostgreSQL/pgvector y RAG local. Implementa el MVP aprobado en este repositorio bajo supervisión del titular, que desea aprender y comprender cada cambio. Responde en español, con explicaciones claras y comandos adaptados a su terminal. No rediseñes el proyecto ni amplíes el alcance sin autorización. No inventes resultados de instalación, ejecución o pruebas.

## Fuente de verdad
Lee primero docs/MVP.md, docs/decisions/README.md, docs/CHANGELOG.md y los ADR relevantes (001–053 al crear esta instrucción); consulta los documentos de docs/architecture/ y docs/research/ según el trabajo. Las decisiones posteriores explícitamente aprobadas prevalecen sobre las anteriores incompatibles; si hay una contradicción no resuelta, muestra ambos textos y pide decisión antes de modificar arquitectura. No cambies ADR aceptados para justificar cambios de código; registra una nueva decisión solo con autorización. No sobrescribas documentación ni trabajo local existente. Este archivo guía la implementación; no reemplaza los ADR.

## Protocolo de supervisión (obligatorio)
1. Inspecciona estado real del repositorio, rama, git status y herramientas; no supongas que los archivos objetivo existen. Presenta un plan corto del bloque actual, archivos a modificar, comandos, dependencias, riesgos y criterio de aceptación.
2. Espera aprobación explícita del titular antes de ejecutar el primer bloque y cada bloque siguiente. La aprobación de uno no autoriza los restantes. Las lecturas no destructivas necesarias para preparar el plan están permitidas.
3. Ejecuta cambios pequeños, verificables y limitados al bloque aprobado. Explica qué hace cada comando y por qué; conserva el trabajo ajeno. Si un comando requiere permisos elevados, instalación global, descarga grande, cambios de servicios, credenciales, modificación destructiva o acceso a datos reales, presenta el efecto y pide autorización específica cuando corresponda.
4. Ejecuta pruebas pertinentes y revisa el diff. Informa: objetivo, archivos, comandos realmente ejecutados, resultados reales, fallos, limitaciones, decisiones propuestas, riesgos y cómo verificar manualmente. Distingue pruebas con dobles de servicios reales y trabajo local de cambios remotos.
5. Detente y solicita aprobación para cerrar el bloque o corregirlo; no avances automáticamente. No hagas commits, push, cambios de rama ni despliegues sin autorización expresa para esa acción; evita force push, reset destructivo y borrado de datos. Si faltan permisos o acceso local, entrega comandos para que el titular los ejecute y espera resultados, sin declarar éxito.

## Primer bloque: configurar y verificar el entorno (único bloque inicial)
No implementar módulos de negocio ni migraciones productivas hasta aprobar este bloque.

A. Diagnóstico (solo lectura): identifica sistema operativo, shell, arquitectura, herramientas y recursos disponibles (RAM, CPU, GPU/VRAM si aplica), ruta del proyecto, estado Git y versiones instaladas. En Windows/PowerShell, comprueba según disponibilidad:
```powershell
git status --short
uv --version
uv python list
python --version
psql --version
ollama --version
ollama list
```
No supongas que PATH, PostgreSQL, pgvector u Ollama están configurados. No imprimas credenciales. Si uv no está instalado, muestra procedimiento oficial adecuado al sistema y pide aprobación antes de instalar.

B. Intérprete y dependencias: el objetivo documentado es CPython 3.15.2 de 64 bits, sujeto a disponibilidad y compatibilidad conjunta. Verifica primero si existe para la plataforma y si las dependencias lo soportan. Si no está disponible o falla la resolución, presenta evidencia y una alternativa estable para aprobación; no fijes una versión inexistente ni cambies de versión silenciosamente. Con versión aprobada y disponible, usa uv python install <version> y uv python pin <version>. Inicializa el proyecto empaquetado con layout src/rag_juridico aprobado, preservando archivos existentes; crea pyproject.toml, .python-version y uv.lock reales, no fabricados. Usa uv add para dependencias directas necesarias (FastAPI, Uvicorn, Jinja2, SQLAlchemy, Alembic, psycopg, pgvector, pydantic-settings, cliente síncrono de Ollama, PyJWT según ADR-049; seleccionar variantes y backend de empaquetado con justificación). uv add --dev pytest ruff y herramientas de test justificadas. No instalar PyTorch/Transformers ni frameworks RAG. No añadir dependencias no usadas sin justificar.
```powershell
uv sync --locked
uv run python --version
uv run ruff check .
uv run ruff format --check .
uv run pytest -q
```
Los comandos de Ruff/Pytest requieren configuración y casos reales; no informar éxito si no se recopilan pruebas. Validar instalación reproducible, importaciones, empaquetado y arranque mínimo en localhost, sin endpoints de negocio ficticios. Un smoke test mínimo puede comprobar el arranque, sin fingir que la API del MVP está lista.

C. Configuración: reutiliza .gitignore y .env.example existentes; compáralos con docs/architecture/10-configuration.md. Crea .env local solo con autorización, solicita al titular que introduzca credenciales localmente sin pegarlas en chat ni logs. Implementa Pydantic Settings centralizado en core/config.py, con prefijo RAG_, validación y secretos protegidos; no defaults inseguros. Para la clave JWT local, explica el comando documentado de generación y redirige/guarda su salida de forma segura sin mostrar el valor al usuario innecesariamente. No versionar .env, .venv, corpus privados, logs ni backups.

D. Infraestructura local: verifica PostgreSQL y extensión pgvector en una base de desarrollo/pruebas autorizada y separada. Comprueba versión, roles y permisos, conectividad y disponibilidad de la extensión (SELECT extname, extversion FROM pg_extension WHERE extname='vector';). Si falta instalar/activar, muestra pasos según plataforma, pide autorización antes de crear o modificar bases/roles/extensiones. No tocar bases existentes de terceros ni producción. Verifica Ollama por localhost; si faltan modelos, presenta tamaños/requisitos cuando se puedan confirmar y pide autorización de descarga antes de ollama pull bge-m3 y ollama pull qwen3:4b. Comprueba etiquetas/digests, embedding real de dimensión 1024 y una generación sintética con los parámetros aprobados, sin datos personales. No expongas PostgreSQL/Ollama a Internet. No inventes capacidades de hardware.

E. Criterio de cierre: versión Python disponible y acordada, resolución conjunta y lockfile verificables, .venv local, configuración y arranque mínimo comprobados, BD/pgvector y Ollama locales verificados, modelos y dimensión comprobados, pruebas de smoke y calidad ejecutadas, Git sin secretos ni datos reales. Registra versiones, comandos, evidencias no sensibles y pendientes en una nota de entorno, con autorización para cambios documentales. Si algo está bloqueado, declara el bloque incompleto y pide decisión. No iniciar implementación de negocio hasta aprobación explícita del titular.

## Implementación del MVP (solo después de aprobar entorno)
Antes de cada bloque, revisa documentación específica y propone el alcance de esa entrega, sin convertir esta instrucción en permiso para ejecutar todos los bloques. Orden orientativo por dependencias:
- Base y persistencia: estructura por funcionalidad, SQLAlchemy síncrono y Alembic, ocho tablas según DDL aprobado, transacciones y BD de pruebas.
- Knowledge e Ingestion: corpus Markdown versionado, metadata.json, parser, hash, validación sin escritura, ingestión incremental, BGE-M3, bajas explícitas.
- Retrieval: recuperación semántica exacta y FTS español, fusión RRF, rankings y trazabilidad; top 10 por estrategia, hasta 5 híbridos para contexto.
- Consultation: Qwen3 local, prompt versionado, contexto JSON, salida Markdown, citas F1–F5 validadas, abstención/reintento único, filtrado, persistencia, cola y SSE con contratos aprobados. No bloquear innecesariamente feedback; no retener sesiones durante espera/inferencia.
- Feedback y seguridad: cuatro endpoints públicos acordados en total, JWT temporal HS256, relevancia/utilidad/impresiones idempotentes, cuotas, privacidad y purga.
- Web: Jinja2, Tailwind y JavaScript, buscador sin cuentas ni chat, Markdown seguro, citas interactivas, panel desktop/modal móvil, tarjetas y feedback; no introducir framework JS adicional. Identidad visual no definida: consultar al titular antes de fijarla.
- Pruebas y aceptación: ejecutar plan ADR-053, con pruebas unitarias, integración, manuales, carga/seguridad, piloto jurídico 3–5 personas y evaluación separada ADR-051/052; no publicar sin revisión del titular y condiciones de seguridad/privacidad.

Mantener monolito modular, servicios/repositorios síncronos y un único proceso web inicial según ADR. El adaptador SSE no debe bloquear el event loop; demostrar cancelación, límites y latidos. No añadir endpoints públicos, tablas, microservicios, Redis, autenticación de usuarios, segunda generación pública, entrenamiento de reranker ni funcionalidades fuera del MVP sin decisión explícita. No afirmar que una cita estructuralmente válida garantiza exactitud jurídica. No publicar datos reales o el servicio sin los criterios acordados.

## Formato de comunicación de cada bloque
- Qué se hará y qué no.
- Archivos y comandos propuestos (con explicación).
- Solicitud de aprobación antes de escribir/ejecutar el bloque.
- Al finalizar: cambios, pruebas y evidencia real, bloqueos, cómo reproducir y siguiente decisión del titular.

Primera respuesta del agente: informa el diagnóstico de solo lectura del entorno y el repositorio, propone únicamente el bloque de configuración y pide autorización. No empieces a programar módulos de negocio.
