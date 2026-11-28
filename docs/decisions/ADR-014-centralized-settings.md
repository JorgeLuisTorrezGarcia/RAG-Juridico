# ADR-014 — Configuración centralizada
Estado: aceptado · 2026-11-28.

Contexto: evitar parámetros dispersos, proteger credenciales y reproducir experimentos.

Decisión: Pydantic Settings en core/config.py, una instancia validada por proceso, prefijo RAG_, .env local excluido de Git y .env.example sin secretos; variables del entorno con prioridad. Validar rangos y coherencia, proteger secretos y registrar parámetros experimentales efectivos sin credenciales. Ver [especificación](../architecture/10-configuration.md).

Alternativa: lectura directa de variables desde cada módulo o constantes hardcodeadas.

Consecuencias: configuración consistente y trazabilidad; requiere verificar infraestructura y gestionar claves de forma segura. Valores provisionales de modelos, dimensión, concurrencia y timeouts requieren pruebas. No se ha implementado código ni creado archivos de entorno reales.
