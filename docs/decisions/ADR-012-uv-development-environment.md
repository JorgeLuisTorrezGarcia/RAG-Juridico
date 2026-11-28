# ADR-012 — uv y entorno reproducible
Estado: aceptado · 2026-11-28; versión objetivo de Python condicionada a validación.

Contexto: aprender prácticas profesionales de Python, simplificar la gestión de dependencias y facilitar la reproducibilidad experimental.

Decisión: utilizar uv como gestor oficial del intérprete, dependencias y entorno virtual; mantener pyproject.toml, .python-version y uv.lock en Git y excluir .venv. Adoptar como objetivo inicial CPython 3.15.2 estándar de 64 bits, sujeto a instalación y pruebas de compatibilidad conjunta. Ver [entorno de desarrollo](../architecture/09-development-environment.md).

Alternativa: gestionar pip y venv manualmente; siguen siendo conocimientos útiles.

Consecuencias: flujo unificado y dependencias bloqueadas; las versiones de infraestructura y modelos externos deben registrarse aparte. No se ha generado uv.lock ni instalado dependencias. Si aparecen incompatibilidades, revisar el objetivo de Python con el usuario antes de cambiarlo.
