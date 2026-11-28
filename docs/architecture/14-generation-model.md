# Modelo generativo — Qwen3 4B
Versión 0.1.0 — 2026-11-28. Selección aprobada; validación local pendiente.

## Decisión
Usar Qwen3 4B cuantizado mediante Ollama como único LLM generativo inicial del MVP. La etiqueta de referencia es qwen3:4b; la variante Q4_K_M es la opción inicial recomendada, sujeta a confirmar el artefacto efectivo. No se ha verificado que esté instalado en el equipo ni ejecutado una prueba. El tamaño publicado de descarga de la variante cuantizada es aproximadamente 2.5 GB, no una medida del consumo de RAM/VRAM durante la inferencia.

BGE-M3 continúa como modelo de embeddings. La generación no cambia los algoritmos semántico e híbrido: una respuesta por consulta a partir de los artículos híbridos seleccionados, hasta cinco según límites aprobados y presupuesto efectivo de contexto.

## Integración y límites
- Consultation coordina recuperación, construcción del contexto y generación; LLMService encapsula la llamada síncrona a Ollama. No crear abstracciones multiproveedor ni selector de modelos para usuarios.
- Configurar RAG_GENERATION_MODEL=qwen3:4b. Verificar etiqueta, digest, cuantización y versión efectiva, y conservar la identidad del modelo y versión de prompt por consulta. La persistencia de parámetros adicionales de generación se concretará antes de implementar.
- Mantener transacciones de BD cortas, sin retener conexiones durante inferencia. Validar concurrencia, tiempos de espera y consumo al alternar BGE-M3 y Qwen3.
- Fundamentación estricta y reconocimiento de fuentes insuficientes aprobados en [ADR-022](../decisions/ADR-022-strict-grounding.md). Pendientes: diseño detallado del prompt jurídico, modo de razonamiento, temperatura, longitud máxima de respuesta, presupuesto de contexto y validación de salida. La política de un único reintento por citas inválidas se aprobó en [ADR-025](../decisions/ADR-025-invalid-citation-retry.md); aplicar límite total de tiempo a la consulta, sin proveedor de respaldo. El manejo de contexto vacío, parcial y posibles diferencias se aprobó en [ADR-026](../decisions/ADR-026-insufficient-context.md); no llamar al LLM ante recuperación exitosa sin contexto disponible y distinguir fallos técnicos. La defensa frente a prompt injection en tres niveles está aprobada en [ADR-027](../decisions/ADR-027-prompt-injection-defense.md); el modelo no dispone de acceso directo a herramientas, BD, comandos ni credenciales. La estructura lógica del contexto RAG está aprobada en [ADR-028](../decisions/ADR-028-rag-context-structure.md): identificador de fuente, normativa, número, título opcional y texto completo; métricas experimentales fuera del prompt. La política de selección dinámica por presupuesto está aprobada en [ADR-029](../decisions/ADR-029-dynamic-context-budget.md); reservar salida, recorrer hasta 10 candidatos híbridos e incluir hasta 5 artículos completos que quepan. Valores efectivos pendientes de pruebas. No truncar texto jurídico silenciosamente ni presentar razonamiento interno como evidencia.
- No enviar preguntas, contexto o respuestas a Gemini u otros proveedores externos como fallback ante errores. Mantener Ollama en infraestructura controlada y aplicar las medidas de privacidad ya acordadas; ejecución local no garantiza por sí sola privacidad.

## Gemini — evaluación posterior, fuera del MVP
No integrar API de Google AI Studio, claves, dependencias ni selección pública de proveedores en esta fase. Se reserva Gemini como candidato experimental. Antes de utilizarlo, revisar condiciones vigentes de tratamiento de datos, cuotas, costes y disponibilidad en Bolivia. En servicios gratuitos, las condiciones de Google pueden permitir uso de entradas y salidas para mejorar productos y revisión humana; no enviar consultas reales, datos personales ni información jurídica confidencial en esas condiciones.

Propuesta futura: comparar Qwen3 y Gemini con consultas sintéticas o datos no identificables y autorizados, mismo contexto recuperado y criterios equivalentes. Medir fidelidad a las fuentes, exactitud jurídica mediante revisión experta, alucinaciones, abstención ante evidencia insuficiente, latencia y coste. No confundir comparación de generadores con evaluación de recuperación; mantener el LLM fijo en el experimento inicial semántico/híbrido.

## Validación local pendiente
1. Confirmar variante con ollama list y ollama show qwen3:4b; registrar digest.
2. Probar consultas en español con artículos del corpus, calidad y citas.
3. Medir latencia, RAM/VRAM y comportamiento con ambos modelos locales.
4. Determinar ventana de contexto efectiva y presupuesto del prompt; no asumir que cinco artículos completos caben siempre.
5. Evaluar errores y límites antes de publicación.

Referencias: https://ollama.com/library/qwen3 ; https://ai.google.dev/gemini-api/terms ; https://ai.google.dev/gemini-api/docs/pricing .

No se ha instalado ni ejecutado Qwen3 desde esta conversación; no hay benchmark ni código implementado.
