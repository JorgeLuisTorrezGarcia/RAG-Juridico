# Cambios de documentación

## 0.2.48 — 2026-11-28
- Añadida instrucción única AGENTS.md para configuración del entorno e implementación supervisada, con aprobación por bloque, pruebas y límites de alcance. Añadidos .gitignore y .env.example sin secretos.
- Sin instalación local, resolución de dependencias, lockfile, código de negocio ni pruebas ejecutadas. Sin nueva decisión arquitectónica.

## 0.2.47 — 2026-11-28
- ADR-053: cinco niveles de pruebas, casos y responsables, piloto jurídico de 3–5 personas, registro de defectos y criterios de aceptación por etapas.
- Sin implementación, ejecución ni resultados; reclutamiento, entorno y objetivos de rendimiento medidos pendientes. No se añaden tablas ni endpoints.

## 0.2.46 — 2026-11-28
- ADR-051: protocolo comparativo offline, muestra piloto y objetivo de prueba, relevancia experta, nDCG@10 principal, métricas secundarias y evaluación de respuesta separada.
- ADR-052: feedback observacional, señales de exposición/utilidad, límites y condiciones para reranker futuro; se conserva ADR-050. Sin implementación, datos, experimentos ni cambios de esquema o endpoints.

## 0.2.45 — 2026-11-28
- ADR-048: cuotas por red/globales, protección inicial contra abusos y condiciones de publicación segura.
- ADR-049: JWT HS256 de feedback, una hora de vigencia, validación y rotación de clave.
- ADR-050: minimización, filtrado previo y retención inicial de consultas 90 días, logs 14 y copias 30; purga diaria. Revisión jurídica/ética y aviso/contacto real pendientes antes de uso público. Sin implementación, pruebas ni nuevos endpoints o tablas.

## 0.2.44 — 2026-11-28
- Por delegación de diseño, ADR-046 fija cola FIFO local, una generación, tres en espera, máximo 120 s acumulados y ocho consultas en curso.
- ADR-047 define contrato Consultation, siete eventos SSE, errores, mapa de citas, límites de entrada y corrección 201/204 de feedback. Valores iniciales no medidos; implementación, validación y seguridad pendientes.

## 0.2.43 — 2026-11-28
- Aprobada cola de espera limitada y configurable para Qwen3, con una generación simultánea inicial y comunicación real de espera por SSE. Añadido ADR-045; se distingue de un intermediario externo de mensajería.
- Capacidad, tiempo máximo, disciplina, retirada de solicitudes abandonadas, saturación, contrato SSE de espera y mecanismo de coordinación pendientes. Sin implementación, pruebas ni cambios de esquema o endpoints.

## 0.2.42 — 2026-11-28
- Aprobada política de desconexión SSE: cancelar consultas abandonadas cuando sea posible, conservar resultados completos ya persistidos y registrar únicamente datos mínimos de interrupción; no guardar respuestas parciales ni reanudar SSE. Añadido ADR-044.
- Pendientes mecanismo de cancelación, verificación con Ollama, campos mínimos y pruebas. Sin implementación, nuevos endpoints ni cambios de esquema.

## 0.2.41 — 2026-11-28
- Aprobada organización JSON de datos SSE en tres familias: progreso, finalización con resultado validado y error seguro. Añadido ADR-043 y ejemplos ilustrativos.
- Esquemas exactos, contrato de Consultation, negociación HTTP, catálogo de errores y desconexiones pendientes. Sin implementación, pruebas, nuevos endpoints ni cambios al esquema.

## 0.2.40 — 2026-11-28
- Aprobados seis eventos SSE: searching, generating, validating, retrying, completed y error; fetch sobre el POST de consultas existente. Añadido ADR-042.
- Payloads, tratamiento HTTP y de desconexiones, integración síncrona y pruebas pendientes. Sin nuevos endpoints, cambios al esquema ni implementación.

## 0.2.39 — 2026-11-28
- Aprobado SSE para comunicar etapas reales y entregar la respuesta jurídica final validada; añadida descripción breve y comparación con polling y WebSockets en ADR-041.
- Propuesta de fetch sobre POST existente; contrato de eventos, integración síncrona, desconexiones, tiempos y pruebas pendientes. No se transmiten tokens sin validar. Sin implementación ni cambios de esquema o nuevos endpoints.

## 0.2.38 — 2026-11-28
- Aprobado mostrar etapas reales de búsqueda, generación y verificación, indicador de carga indeterminado y bloqueo temporal del botón de búsqueda, sin porcentajes ni estimaciones inventadas. Añadido ADR-040.
- Transporte de eventos, contrato HTTP, errores, desconexiones y pruebas pendientes. Sin implementación ni cambios al esquema o endpoints.

## 0.2.37 — 2026-11-28
- Aprobada interfaz principal minimalista de búsqueda jurídica: identidad, campo central y botón de búsqueda, respuesta con citas, valoración de utilidad y tarjetas de resultados con feedback. Sin cuentas, barra de conversaciones ni historial público. Añadido ADR-039.
- Identidad visual, estados de la vista, maqueta, implementación y pruebas pendientes; sin cambios al esquema o endpoints.

## 0.2.36 — 2026-11-28
- Aprobada valoración binaria voluntaria de la utilidad de la respuesta mediante dos controles al final de la respuesta, con guardado automático y posibilidad de modificación durante vigencia del token. Añadido ADR-038.
- Evaluar utilidad de respuesta de forma independiente de relevancia de artículos; detalles de métricas de abstenciones y errores, accesibilidad y pruebas pendientes. Sin implementación ni cambios al esquema o endpoints.

## 0.2.35 — 2026-11-28
- Aprobado guardado automático al valorar la relevancia de un artículo, sin botón de envío adicional y con posibilidad de modificar la valoración. Añadido ADR-037.
- Propuestos estados de guardado, confirmación de éxito y recuperación ante errores; interfaz de utilidad de respuesta y pruebas pendientes. Sin implementación ni cambios al esquema o endpoints.

## 0.2.34 — 2026-11-28
- Aprobado criterio inicial de exposición: 50 % de la tarjeta visible durante un segundo continuo mediante IntersectionObserver. Se solicita sustituir el botón genérico de expansión por una invitación a revisar y valorar más artículos; texto concreto propuesto, sujeto a revisión. Añadido ADR-036.
- Se mantiene feedback voluntario y neutral; agrupación de impresiones, exposición del detalle, redacción final, implementación y pruebas pendientes. Sin cambios al esquema o endpoints.

## 0.2.33 — 2026-11-28
- Aprobadas tarjetas de artículos recuperados debajo de la respuesta, primeros cinco resultados híbridos inicialmente visibles y botón «Ver más artículos» para los restantes. Cada tarjeta incluye identificación, acceso al texto completo, enlace oficial y valoración de relevancia. Añadido ADR-035.
- Detalles de presentación, medición de exposición y contrato público pendientes. Sin implementación, pruebas ni cambios al esquema o endpoints.

## 0.2.32 — 2026-11-28
- Aprobado detalle de citas en panel lateral para computadoras y modal para móviles, conservando artículo completo, enlace oficial y posición de lectura. Añadido ADR-034.
- Punto de corte responsive, accesibilidad, dimensiones, medición de exposición y pruebas pendientes. Sin implementación ni cambios de esquema o API.

## 0.2.31 — 2026-11-28
- Aprobadas citas numéricas clicables dentro de la respuesta, vinculadas con el artículo completo y enlace oficial mediante referencias verificadas por el backend. Añadido ADR-033.
- Diseño visual concreto, contrato JSON del mapa de citas, renderizado, medición de exposición y pruebas pendientes; sin implementación ni cambios al esquema.

## 0.2.30 — 2026-11-28
- Aprobada salida de Qwen3 en Markdown estructurado y flexible, transportada mediante API JSON y convertida de forma segura a HTML en la vista. Añadido ADR-032 y actualizado el borrador del prompt.
- Bibliotecas de renderizado/sanitización, representación de citas, contrato público y pruebas pendientes; sin implementación ni cambios al esquema.

## 0.2.29 — 2026-11-28
- Aprobado JSON como formato interno del contexto jurídico enviado al LLM. Distinguir contexto de entrada, respuesta de la API y presentación HTML. Añadido ADR-031.
- Formato de salida del LLM, contrato público detallado y presentación de citas pendientes; sin implementación ni pruebas.

## 0.2.28 — 2026-11-28
- Aprobados parámetros iniciales Qwen3: temperature 0.7, top_p 0.8, top_k 20, min_p 0.0, num_ctx 8192, num_predict 1024 y think=false; configuración centralizada con Pydantic Settings. Añadido ADR-030, explicación de parámetros y comandos de prueba Ollama.
- Validación local, capacidad, calidad, persistencia de configuración efectiva y tratamiento de generación incompleta pendientes; sin implementación ni comandos ejecutados.

## 0.2.27 — 2026-11-28
- Aprobada administración dinámica del contexto: contabilizar entrada, reservar generación, recorrer ranking híbrido e incluir hasta cinco artículos completos que quepan, omitiendo los demasiado extensos sin truncarlos. Registrar fuentes efectivamente enviadas. Añadido ADR-029.
- Valores numéricos, recuento efectivo, tratamiento de límites y pruebas locales pendientes; sin implementación ni cambios al esquema físico.

## 0.2.26 — 2026-11-28
- Aprobada estructura lógica del contexto RAG: identificador temporal de fuente, normativa, número de artículo, título opcional y contenido íntegro. Embeddings, puntuaciones y métricas experimentales permanecen fuera del prompt. Añadido ADR-028.
- Serialización, delimitación, presupuesto de tokens y selección efectiva pendientes; sin implementación, pruebas ni cambios en esquema o API.

## 0.2.25 — 2026-11-28
- Aprobada protección frente a prompt injection directa e indirecta en tres niveles: entrada y separación de datos, instrucciones de sistema, validación de salida y aislamiento del modelo. Sin detector especializado ni listas de palabras prohibidas inicialmente. Añadido ADR-027 y actualizado borrador del prompt.
- Pendientes límites de entrada, serialización, presentación segura y pruebas específicas; no se garantiza inmunidad ni se ha implementado o probado la defensa.

## 0.2.24 — 2026-11-28
- Aprobado mensaje predeterminado sin llamar al LLM ante recuperación exitosa sin contexto; respuesta parcial fundamentada y descripción de posibles diferencias entre fuentes sin resolver contradicciones normativas automáticamente. Añadido ADR-026 y actualizado el borrador del prompt.
- Detector de contradicciones fuera del MVP; estados, métricas y contratos de error pendientes de concreción. Sin implementación ni pruebas.

## 0.2.23 — 2026-11-28
- Aprobado un único reintento automático ante referencias inválidas, usando el mismo contexto; si persisten, descartar la salida y devolver mensaje controlado. Máximo dos generaciones bajo esta política, una respuesta pública. Añadido ADR-025.
- Persistencia de intentos, códigos HTTP, citas ausentes, presupuesto temporal y validación semántica pendientes; sin implementación ni pruebas.

## 0.2.22 — 2026-11-28
- Aprobada estructura flexible de respuestas jurídicas según la complejidad de cada consulta, manteniendo fundamentación estricta, citas verificables y reconocimiento de limitaciones. Añadido ADR-024 y actualizado el borrador del prompt.
- Políticas de validación de salida, presentación pública de fuentes y construcción del contexto pendientes; sin implementación ni pruebas.

## 0.2.21 — 2026-11-28
- Aprobada citación mediante identificadores temporales F1–F5 asignados a fuentes efectivamente enviadas a Qwen3 y verificados por el backend; resolución de referencias y enlaces desde registros del corpus. Añadido ADR-023 y actualizado el borrador del prompt.
- Notación, persistencia de correspondencia, representación pública y manejo de referencias inválidas requieren concreción; sin implementación, cambios de esquema ni pruebas.

## 0.2.20 — 2026-11-28
- Aprobada fundamentación jurídica exclusiva en el contexto recuperado y reconocimiento explícito de evidencia insuficiente; no completar con conocimientos jurídicos del entrenamiento. ADR-022 y borrador documental del prompt añadidos.
- Citación, estructura, construcción del contexto, seguridad y validación de salida pendientes de diseño; sin implementación ni pruebas.

## 0.2.19 — 2026-11-28
- Aprobado Qwen3 4B cuantizado mediante Ollama como único modelo generativo del MVP; Gemini queda como candidato para evaluación experimental futura con consultas sintéticas o no identificables, sin integración ni fallback externo inicial. Añadidos ADR-021 y diseño de generación.
- Pendientes verificar instalación, cuantización, digest, contexto, calidad, latencias y recursos locales; parámetros de generación y prompt aún no definidos. Sin implementación ni pruebas.

## 0.2.18 — 2026-11-28
- Aprobado BGE-M3 mediante Ollama para embeddings densos, dimensión nominal 1024, con recuperación exacta por coseno y RRF existente. El titular informa que ya tiene instalado el modelo. ADR-020 y diseño de embeddings añadidos.
- Capacidad publicada de 8192 tokens; confirmar salida, contexto efectivo, digest, calidad y latencias locales. No se ha ejecutado el modelo ni implementado código. Qwen3 4B sigue como candidato generativo.

## 0.2.17 — 2026-11-28
- Aprobado chunking por artículo completo, un embedding por versión, sin división automática ni truncamiento silencioso. Añadido ADR-019; se mantienen ocho tablas.
- Pendientes capacidad efectiva del modelo, análisis de longitudes, estrategia de excepciones y presupuesto del prompt; sin implementación ni pruebas.

## 0.2.16 — 2026-11-28
- Aprobada política de artículos nuevos, modificados, sin cambios y ausentes. Ausencia no causa desactivación; baja manual y explícita, conservando versiones históricas. Añadido ADR-018.
- Comandos administrativos, reconciliación, reactivación y registro operativo pendientes de concreción; no se ha modificado el corpus ni ejecutado bajas.

## 0.2.15 — 2026-11-28
- Aprobado metadata.json por normativa; estructura mínima alineada con documents (source_key, name, type, official_url), validación Pydantic y tratamiento de errores. ADR-017 añadido.
- No se han creado archivos de corpus reales ni implementado el lector. Bajas y reconciliación pendientes.

## 0.2.14 — 2026-11-28
- Aprobados los modos CLI de validación e ingestión, un Markdown por artículo, título opcional, número y contenido obligatorios, UTF-8 y conservación íntegra de incisos. Se añade ADR-016 y diseño de ingestión.
- Validación sin efectos en BD ni Ollama; ingestión incremental de archivos válidos. Política de bajas, formato exacto de metadatos y casos límite del parser pendientes; no se ha inspeccionado el corpus completo ni implementado código.

## 0.2.13 — 2026-11-28
- Aprobado RRF sin ponderaciones como algoritmo inicial de recuperación híbrida, constante configurable 60. Se documenta reutilización del ranking semántico, FTS en español, deduplicación, desempate y profundidad provisional de 20 candidatos por ranking.
- Investigación personal sigue pendiente y no bloquea el MVP. No se ha implementado ni validado experimentalmente el algoritmo.

## 0.2.12 — 2026-11-28
- Registrada ruta de investigación personal solicitada por el titular: recuperación semántica, textual, RRF, alternativas de fusión y evaluación, con bibliografía, tareas y plantilla de conclusiones.
- RRF y parámetros de fusión continúan pendientes; sin implementación ni resultados experimentales.

## 0.2.11 — 2026-11-28
- Aprobada configuración centralizada con Pydantic Settings, prefijo RAG_, validación al inicio, protección de secretos y trazabilidad experimental. Añadidos especificación de configuración y ADR-014.
- Valores de modelos, dimensión, concurrencia y timeouts sujetos a pruebas; no se ha implementado config.py ni creado archivos de entorno reales.

## 0.2.10 — 2026-11-28
- Aprobada programación síncrona para endpoints de negocio, servicios, repositorios, ingestión y cliente de Ollama; ADR-013 añadido. Transacciones cortas, liberación de conexiones durante inferencia y concurrencia controlada. Parámetros concretos y pruebas de carga pendientes; sin implementación.

## 0.2.9 — 2026-11-28
- Aprobado uv como gestor oficial de dependencias, Python y entorno virtual. Adoptar pyproject.toml, uv.lock, .python-version y .venv.
- Python 3.15.2 como objetivo inicial sujeto a resolución, instalación y pruebas de dependencias. Añadidos documento de entorno y ADR-012; no se ha creado el entorno ni generado el lockfile.

## 0.2.8 — 2026-11-28
- Aprobado el diseño físico de las ocho tablas, tipos, restricciones, índices iniciales y reglas RESTRICT/CASCADE. Se incorpora DDL de referencia y ADR-011.
- VECTOR(1024) permanece provisional; no se ha ejecutado SQL ni creado migraciones. Pendientes las pruebas y detalles de implementación.

## 0.2.7 — 2026-11-28
- Aprobada búsqueda vectorial exacta inicial con pgvector; HNSW queda como optimización futura condicionada a mediciones. ADR-010 añadido.
- DDL de las ocho tablas, otros índices y dimensión del vector continúan en revisión; no se ejecutaron migraciones.

## 0.2.6 — 2026-11-28
- Aprobados los contratos de los tres endpoints de Feedback: valoración binaria de respuesta y artículo, registro de visualizaciones por result_ids, Authorization Bearer, unicidad de valoraciones y primera fecha de exposición. Sin comentarios ni estrellas.
- Registrados códigos HTTP acordados y nota de revisión sobre 201 en creación mediante PUT. Contrato detallado de Consultation y detalles de implementación pendientes.

## 0.2.5 — 2026-11-28
- Aprobado token de feedback firmado, con vigencia inicial configurable de una hora (3600 segundos) desde su emisión y sin tabla adicional de tokens. La validación de firma, vencimiento y consulta asociada será obligatoria. Formato y detalles técnicos pendientes; sin implementación.

## 0.2.4 — 2026-11-28
- Aprobada la separación entre la respuesta pública de Consultation y los datos experimentales internos. La entrada contiene únicamente la pregunta; la salida contiene respuesta, identificador, resultados híbridos, identificación del contexto y token temporal. Contratos JSON detallados pendientes.

## 0.2.3 — 2026-11-28
- Aprobados cuatro endpoints públicos de negocio bajo /api/v1, respuesta inicial con todos los resultados híbridos y token temporal por consulta para autorizar feedback y visualizaciones.
- Añadidos diseño de API y ADR-009. Contratos JSON, códigos HTTP y detalles de autorización pendientes; sin implementación.

## 0.2.2 — 2026-11-28
- Aprobado que únicamente Consultation y Feedback expongan endpoints públicos de negocio; Knowledge y Retrieval internos e Ingestion por CLI. Contratos HTTP concretos pendientes.

## 0.2.1 — 2026-11-28
- Aprobada la estructura del código con layout src, módulos por funcionalidad y capas internas según necesidad.
- Adoptados PEP 8, type hints, Ruff, Pytest, pyproject.toml y entorno virtual; documentación y ADR-008 añadidos. Sin código de aplicación todavía.

## 0.2.0 — 2026-11-28
- Aprobados el modelo de datos de ocho tablas, los diagramas de secuencia y el despliegue inicial local.
- Top 10 por estrategia, hasta 20 registros totales por consulta, top 5 híbrido para generación y visualización inicial, hasta 10 híbridos evaluables; top_k configurable. ADR-007 actualiza los límites de ADR-002.
- DDL, índices, restricciones, modelos definitivos, API, privacidad/retención, pruebas y publicación segura siguen pendientes.

## 0.1.1 — 2026-11-28
- Aprobado conservar prompt_version y limitar status a COMPLETED/FAILED; persistencia al finalizar o capturar error.
- Modelo de datos actualizado; revisión detallada aún pendiente.

## 0.1.0 — 2026-11-28
- Baseline del MVP: buscador anónimo, monolito modular, Ollama local, doble recuperación, respuesta híbrida única, feedback voluntario y filtrado básico de privacidad.
- Ingestión manual, incremental y versionada; documentación de contexto, módulos, datos, secuencias, despliegue y ADR.

Este registro describe decisiones de diseño, no versiones de software implementado.
