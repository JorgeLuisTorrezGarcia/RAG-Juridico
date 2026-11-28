# ADR-030 — Parámetros iniciales de generación Qwen3
Estado: aceptado · 2026-11-28.

Decisión: adoptar como perfil inicial experimental Qwen3 4B sin thinking, temperature=0.7, top_p=0.8, top_k=20, min_p=0.0 (incluido en la propuesta escrita), num_ctx=8192 y num_predict=1024. Configurar mediante Pydantic Settings con prefijo RAG_GENERATION_. Mantener perfil fijo durante la comparación inicial de recuperación. Ver [explicaciones, comandos y ejemplo API](../architecture/14-generation-model.md#parámetros-iniciales-de-generación-aprobados) y [configuración](../architecture/10-configuration.md).

Motivo: recomendaciones oficiales Qwen3 en modo no thinking y equilibrio experimental entre memoria, longitud y latencia. No se presume mejor exactitud jurídica por temperatura baja. Evaluar 4096 de contexto si 8192 resulta inviable, y otras temperaturas en experimentos controlados.

Consecuencias: valores sujetos a validación de calidad y recursos del equipo; persistencia efectiva, márgenes de tokens y manejo de salida incompleta por concretar. No se han ejecutado comandos, cambiado el entorno real ni implementado código.
