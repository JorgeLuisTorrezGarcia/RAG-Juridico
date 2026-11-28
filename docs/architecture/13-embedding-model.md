# Modelo de embeddings — BGE-M3
Versión 0.1.0 — 2026-11-28. Selección aprobada; validación local pendiente.

## Elección
BGE-M3 (BAAI), mediante Ollama local. El titular indica que ya dispone del modelo instalado. No se ha accedido a su equipo ni comprobado la etiqueta, digest, configuración o rendimiento de su instalación.

La ficha oficial indica 1024 dimensiones, longitud máxima de entrada de 8192 tokens y soporte multilingüe. Ollama publica una variante de aproximadamente 1.2 GB de descarga; no equivale al consumo de RAM/VRAM en ejecución. El contexto efectivo dependerá de la instalación. Referencias:
- https://huggingface.co/BAAI/bge-m3
- https://ollama.com/library/bge-m3

## Integración inicial
- Usar únicamente embeddings densos de BGE-M3 para artículos y consultas. No usar sus modos sparse ni multi-vector en el MVP; PostgreSQL FTS sigue como componente léxico y RRF como fusión.
- Un vector de 1024 dimensiones por versión completa de artículo y un embedding por consulta reutilizado en ambas estrategias. Mantener similitud coseno y búsqueda exacta.
- RAG_EMBEDDING_MODEL=bge-m3 y RAG_EMBEDDING_DIMENSIONS=1024. Confirmar que la etiqueta local resuelve al modelo previsto y registrar su digest y parámetros efectivos. No mezclar vectores generados por revisiones incompatibles.
- Propuesta de entrada: número, título si existe, nombre de norma y contenido completo de artículo; consulta en lenguaje natural sin prefijo de instrucción especial (la ficha BAAI indica que no lo requiere). Serialización exacta versionada pendiente.
- Evitar truncamiento automático: comprobar límite efectivo y reportar entradas demasiado extensas sin activar una versión incompleta. Mantener esquema de ocho tablas y DDL de referencia VECTOR(1024), sin ejecutar migraciones.

## Verificación pendiente
1. Revisar modelo local con ollama list y ollama show bge-m3; registrar identidad de artefacto y parámetros.
2. Solicitar un embedding de muestra, verificar 1024 componentes finitos y vector no nulo.
3. Analizar longitudes reales del corpus y comprobar que los artículos se procesan íntegros dentro del contexto efectivo.
4. Medir tiempos de ingestión, latencia por consulta, RAM/VRAM y comportamiento al alternar con el LLM; no se ha comprobado ejecución simultánea.
5. Evaluar relevancia con consultas jurídicas en español y juicios independientes. Soporte multilingüe no garantiza calidad en normativa boliviana.
6. Definir migración/reindexación al cambiar modelo, digest o serialización de entrada. No mezclar espacios vectoriales; preservar referencias históricas.

El LLM generativo fue seleccionado posteriormente mediante [ADR-021](../decisions/ADR-021-qwen3-generation.md). Sin implementación, ejecución ni benchmark.
