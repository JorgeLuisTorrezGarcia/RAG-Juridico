# Modelo generativo — Qwen3 4B
Versión 0.1.1 — 2026-11-28. Selección y parámetros iniciales aprobados; validación local pendiente.

## Decisión
Usar Qwen3 4B cuantizado mediante Ollama como único LLM generativo inicial del MVP. La etiqueta de referencia es qwen3:4b; la variante Q4_K_M es la opción inicial recomendada, sujeta a confirmar el artefacto efectivo. No se ha verificado que esté instalado en el equipo ni ejecutado una prueba. El tamaño publicado de descarga de la variante cuantizada es aproximadamente 2.5 GB, no una medida del consumo de RAM/VRAM durante la inferencia.

BGE-M3 continúa como modelo de embeddings. La generación no cambia los algoritmos semántico e híbrido: una respuesta por consulta a partir de los artículos híbridos seleccionados, hasta cinco según límites aprobados y presupuesto efectivo de contexto.

## Integración y límites
- Consultation coordina recuperación, construcción del contexto y generación; LLMService encapsula la llamada síncrona a Ollama. No crear abstracciones multiproveedor ni selector de modelos para usuarios.
- Configurar RAG_GENERATION_MODEL=qwen3:4b. Verificar etiqueta, digest, cuantización y versión efectiva, y conservar la identidad del modelo y versión de prompt por consulta. La persistencia de parámetros adicionales de generación se concretará antes de implementar.
- Mantener transacciones de BD cortas, sin retener conexiones durante inferencia. Una generación simultánea inicial y cola limitada configurable según [ADR-045](../decisions/ADR-045-generation-concurrency-queue.md); validar tiempos de espera, concurrencia efectiva y consumo al alternar BGE-M3 y Qwen3.
- Fundamentación estricta y reconocimiento de fuentes insuficientes aprobados en [ADR-022](../decisions/ADR-022-strict-grounding.md). Parámetros iniciales aprobados en ADR-030; quedan pendientes las mediciones locales, diseño final del prompt, presupuesto efectivo y validación de salida. La política de un único reintento por citas inválidas se aprobó en [ADR-025](../decisions/ADR-025-invalid-citation-retry.md); aplicar límite total de tiempo a la consulta, sin proveedor de respaldo. El manejo de contexto vacío, parcial y posibles diferencias se aprobó en [ADR-026](../decisions/ADR-026-insufficient-context.md); no llamar al LLM ante recuperación exitosa sin contexto disponible y distinguir fallos técnicos. La defensa frente a prompt injection en tres niveles está aprobada en [ADR-027](../decisions/ADR-027-prompt-injection-defense.md); el modelo no dispone de acceso directo a herramientas, BD, comandos ni credenciales. La estructura lógica del contexto RAG está aprobada en [ADR-028](../decisions/ADR-028-rag-context-structure.md): identificador de fuente, normativa, número, título opcional y texto completo; métricas experimentales fuera del prompt. La política de selección dinámica por presupuesto está aprobada en [ADR-029](../decisions/ADR-029-dynamic-context-budget.md); reservar salida, recorrer hasta 10 candidatos híbridos e incluir hasta 5 artículos completos que quepan. Valores efectivos pendientes de pruebas. No truncar texto jurídico silenciosamente ni presentar razonamiento interno como evidencia.
- No enviar preguntas, contexto o respuestas a Gemini u otros proveedores externos como fallback ante errores. Mantener Ollama en infraestructura controlada y aplicar las medidas de privacidad ya acordadas; ejecución local no garantiza por sí sola privacidad.

## Parámetros iniciales de generación (aprobados)

Se gestionarán centralmente mediante Pydantic Settings. Los valores de muestreo coinciden con la recomendación de Qwen3 híbrido en modo sin razonamiento; la ventana y longitud de salida son hipótesis locales, no valores óptimos demostrados.

| Opción Ollama | Valor | Variable de entorno | Significado y uso |
| --- | --- | --- | --- |
| temperature | 0.7 | RAG_GENERATION_TEMPERATURE | Regula la aleatoriedad de la selección de tokens; evaluar consistencia sin asumir que una temperatura baja garantiza exactitud. |
| top_p | 0.8 | RAG_GENERATION_TOP_P | Limita candidatos por probabilidad acumulada; favorece generación enfocada. |
| top_k | 20 | RAG_GENERATION_TOP_K | Limita los tokens candidatos más probables por paso; no confundir con top-k de recuperación de artículos. |
| min_p | 0.0 | RAG_GENERATION_MIN_P | Umbral relativo a la probabilidad del token más probable; cero desactiva este filtro. Incluido en la propuesta escrita y en las recomendaciones de Qwen3. |
| num_ctx | 8192 | RAG_GENERATION_NUM_CTX | Ventana de contexto total configurada; afecta memoria y presupuesto de fuentes. |
| num_predict | 1024 | RAG_GENERATION_NUM_PREDICT | Máximo de tokens generados; controlar extensión y detectar finalización por límite. |
| think | false | RAG_GENERATION_THINK | Solicita desactivar el modo de razonamiento explícito inicialmente para reducir latencia y consumo; verificar soporte del modelo local. |

### Comandos y ejemplos de uso (guía de pruebas, no ejecutados)

```powershell
ollama --version
ollama list
ollama show qwen3:4b
ollama show --modelfile qwen3:4b
ollama run qwen3:4b
# En otra terminal, mientras el modelo esté cargado:
ollama ps
```

Configuración prevista para .env.example (solo documentación):

```dotenv
RAG_GENERATION_MODEL=qwen3:4b
# GENERATION
RAG_GENERATION_TEMPERATURE=0.7
RAG_GENERATION_TOP_P=0.8
RAG_GENERATION_TOP_K=20
RAG_GENERATION_MIN_P=0.0
RAG_GENERATION_NUM_CTX=8192
RAG_GENERATION_NUM_PREDICT=1024
RAG_GENERATION_THINK=false
```

Las variables RAG_ pertenecen a nuestra aplicación y Ollama no las aplica automáticamente. LLMService debe convertirlas a la solicitud de Ollama. Ejemplo de prueba independiente desde PowerShell, con Ollama activo y modelo instalado; no constituye el prompt jurídico ni una consulta al corpus.

```powershell
$body = @{
    model = "qwen3:4b"
    messages = @(@{role = "user"; content = "Explica brevemente qué es un token."})
    stream = $false
    think = $false
    options = @{
        temperature = 0.7
        top_p = 0.8
        top_k = 20
        min_p = 0.0
        num_ctx = 8192
        num_predict = 1024
    }
} | ConvertTo-Json -Depth 6
Invoke-RestMethod -Method Post -Uri "http://localhost:11434/api/chat" -ContentType "application/json" -Body $body
```

En /api/chat, think es un campo de primer nivel, no una opción de muestreo. Consultar la identidad y capacidades del artefacto local; inspeccionar message.content, done_reason, prompt_eval_count, eval_count y duraciones. No publicar texto incompleto si la generación se corta por límite. No registrar trazas de razonamiento ni datos sensibles.

### Presupuesto y evaluación

8192 tokens totales menos 1024 reservados para salida dejan como máximo 7168 tokens para entrada antes de contabilizar sistema, pregunta, plantilla, fuentes y márgenes de corrección. El presupuesto de artículos se calcula dinámicamente conforme a ADR-029; no asumir que 6144 tokens de artículos siempre estarán disponibles. Si el equipo no soporta 8192 de forma aceptable, evaluar 4096 antes de cambiar el valor de referencia; comparar también temperaturas 0.1 y 0.3 frente a 0.7. Mantener configuración fija dentro de la comparación de estrategias de recuperación. Registrar parámetros efectivos, identidad del modelo y versión del prompt; soporte de persistencia a concretar sin alterar el esquema en esta decisión.

Referencias oficiales: [Qwen3 Quickstart](https://github.com/QwenLM/Qwen3/blob/main/docs/source/getting_started/quickstart.md), [Ollama Modelfile](https://docs.ollama.com/modelfile), [Ollama Chat API](https://docs.ollama.com/api/chat), [Thinking](https://docs.ollama.com/capabilities/thinking).

Véase [ADR-030](../decisions/ADR-030-generation-parameters.md). No se ha instalado software, ejecutado comandos, creado archivos de entorno reales ni medido rendimiento.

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
