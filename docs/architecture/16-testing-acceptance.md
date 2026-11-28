# Estrategia de pruebas y criterios de aceptación del MVP
Versión 0.1.0 — 2026-11-28. Diseño aprobado por el titular. Plan por ejecutar; no existen resultados ni evidencias de pruebas ejecutadas.

## Objetivo y responsabilidades
Comprobar comportamiento técnico, seguridad, rendimiento, calidad jurídica y usabilidad. El titular ejecuta pruebas de desarrollo y manuales, registra defectos y coordina el piloto. Los participantes del ámbito jurídico revisan relevancia, fundamentación, interpretaciones, citas y experiencia. Se combinan automatización de lógica crítica y pruebas manuales; no se exige automatizar toda la UI. El piloto de 3–5 participantes (abogados o estudiantes avanzados de Derecho; preferir revisión de fondo por profesional con competencia penal boliviana) detecta problemas, no demuestra representatividad ni sustituye la evaluación ciega de ADR-051. No usar casos reales identificables. Participación voluntaria y condiciones de privacidad ADR-050; no publicar datos de participantes.

## 1. Unitarias (Pytest)
- U01: parser UTF-8, número obligatorio, título opcional, incisos íntegros, archivo inválido y artículo demasiado largo sin truncamiento.
- U02: hash, cambios y deduplicación/versionado; validación no escribe ni llama embeddings.
- U03: RRF con rankings pequeños calculados manualmente: ausencia, empate determinista, candidatos repetidos, ranking vacío, top K y presupuesto de contexto.
- U04: JSON y parámetros Ollama, selección íntegra de artículos, [F1]–[F5], citas repetidas/inexistentes, contexto vacío, reintento único y descarte de resultado inválido; validar identificadores no equivale a verificar respaldo jurídico.
- U05: Pydantic Settings, límites de entrada, filtrado antes de inferencia/persistencia, falsos positivos y negativos (números de artículos), no guardar originales.
- U06: JWT válido, expirado, manipulado, algoritmo incorrecto, audiencia/propósito/consulta ajenos; reloj controlado; cuotas y cola FIFO, expiración y retirada de solicitudes.
- U07: métricas de evaluación sobre ejemplos calculados y denominadores; no evaluado no equivale a irrelevante.
Usar fixtures, casos parametrizados, reloj inyectable y dobles de Ollama/repositorios donde corresponda. No confundir tests con dobles con verificación de modelos reales.

## 2. Integración y extremo a extremo
- I01: PostgreSQL + pgvector de prueba aislado; extensión, migraciones Alembic, constraints, claves foráneas, unicidad, transacciones/rollback y persistencia de versiones. No usar SQLite como sustituto de pgvector.
- I02: Ollama local con BGE-M3, comprobar dimensión 1024, Qwen3 4B, digests, parámetros, ventanas y timeouts efectivos. Fallos controlados de conexión; separar pruebas reales de pruebas deterministas con dobles.
- I03: ingestión válida, incremental, repetida, modificada y baja explícita, preservando historia. No usar corpus/BD productivos.
- I04: FastAPI consulta y SSE: searching/queued/generating/validating/retrying/completed/error según etapa real; JSON válido, latidos, único terminal cuando conexión abierta, no tokens provisionales, resultado persistido antes de completed y token.
- I05: top 10 por estrategia, hasta 5 híbridos incluidos según presupuesto, vínculo exacto con versión y mapa de citas, no exponer resultados semánticos ni puntuaciones.
- I06: tres endpoints de feedback/impresiones, 201/204, idempotencia, cambio de valoración, conservación primera exposición, token expirado y rechazo de resultados ajenos; ausencia de evaluación permanece ausente.
- I07: purga de consultas y dependencias vencidas, conservación corpus, copias cifradas y restauración con reaplicación de purga/supresiones. No probar con secretos reales ni datos personales.
Usar entorno y base de datos de pruebas separados. Ejecutar smoke end-to-end con modelos reales y navegador/proxy de despliegue antes de piloto y publicación.

## 3. Funcionales manuales (titular, Postman y navegador)
- M01: buscar referencia explícita, concepto, lenguaje cotidiano, supuesto hipotético y consulta sin evidencia; comprobar resultado, abstención y errores.
- M02: visualizar Markdown seguro; abrir cita numérica, panel lateral desktop/modal móvil, artículo íntegro y enlace oficial; conservar posición de lectura.
- M03: primeros 5 artículos y CTA de revisar/valorar restantes, hasta 10; guardado automático, modificación, fallo y reintento de feedback; utilidad independiente de relevancia.
- M04: exposición 50% durante 1 segundo continuo, pestaña oculta, cambio de consulta, tarjetas altas, temporizador y reintentos, sin inferir lectura; validar con casos del navegador.
- M05: espera real, cola llena, expiración, cerrar/recargar pestaña durante búsqueda, espera y generación, fallo Ollama; sin POST automático ni resultado no validado. Confirmar liberación efectiva de recursos con registros controlados.
- M06: teclado, foco, Escape y retorno de foco en modal, lectura de estados, etiquetas, contraste y zoom; probar teléfono y computadora, tamaños de ventana y navegadores disponibles. Registrar dispositivos reales.
Postman sirve para contratos HTTP; si su versión no muestra SSE progresivo correctamente, usar navegador DevTools o curl -N para comprobar eventos y tiempos. Documentar request/response y resultado esperado sin tokens ni textos sensibles.

## 4. Rendimiento y seguridad
- P01: una consulta en frío/caliente, después carga concurrente escalonada (2, 4, 8 y sobrecarga controlada), perfiles sintéticos, cuotas por red diferenciadas en entorno de pruebas; conservar límite global real. Repetir corridas, medir mediana y p95 de latencia, embedding, recuperación, cola, generación, validación y tiempo total, RAM/VRAM/CPU/GPU, fallos y throughput. Anotar hardware, modelos y configuración.
- P02: verificar una generación activa, tres plazas en espera, 120 s acumulados y máximo ocho consultas admitidas con valores iniciales; FIFO y 429/503/error SSE conforme ADR-046–048. No superar cupos ni iniciar una nueva generación si la anterior no terminó efectivamente; feedback independiente. Confirmar que conexiones/hilos/recursos no se agoten ni queden retenidos.
- P03: desconexión durante cada etapa, cancelación de Ollama y latidos/buffering con proxy real; medir recuperación tras sobrecarga, reinicio y fallo DB/Ollama.
- S01: acceso cruzado a consultas/resultados, token expirado/alterado, fuerza de cuota, IP/cabeceras no confiables, tamaños excesivos, orígenes/hosts no permitidos.
- S02: prompt injection (pregunta y documento), salida Markdown/HTML maliciosa, enlaces inseguros, inyección SQL, errores sanitizados, ausencia de datos sensibles en logs, permisos DB y HTTPS. No afirmar inmunidad; probar también revisión de afirmaciones no sustentadas.
- S03: comprobar no exposición pública de PostgreSQL/Ollama/Swagger, configuración de proxy, secretos y dependencias; no usar pruebas destructivas contra sistemas ajenos.
Los límites operativos documentados son objetivos funcionales iniciales, no una garantía de capacidad. No fijar un objetivo arbitrario de segundos de respuesta sin medir hardware. Definir y documentar SLO de latencia y tasa de éxito a partir de línea base y experiencia del piloto, antes de publicación. No usar los 300 s de timeout de generación como objetivo de rendimiento.

## 5. Piloto jurídico y usabilidad (3–5 participantes)
Presentar tareas sintéticas con el Código Penal: localizar disposición explícita, explicar un concepto, resolver consulta cotidiana, supuesto hipotético con varias fuentes y consulta fuera de cobertura. Permitir búsqueda libre sin datos reales. Solicitar revisión de texto oficial, correspondencia de cita y afirmación, interpretación, omisiones, abstención, utilidad y facilidad de completar tareas; registrar observación, versión del artículo, gravedad y sugerencia sin identificar participantes. Usar códigos de participante solo dentro de piloto controlado conforme revisión de privacidad. Rúbrica propuesta: correcto / parcial / incorrecto / no evaluable, más comentario breve; distinguir relevancia del artículo y respaldo de afirmaciones. Revisar hallazgos con profesional jurídico cuando haya dudas. No confundir valoración subjetiva con validez normativa. Corregir y volver a probar fallos. El piloto de personas no reemplaza la muestra de 20 preguntas de desarrollo, 100 de evaluación y 10 diagnósticas ni los dos revisores independientes de ADR-051; coordinar sin contaminar el conjunto final.

## Registro de pruebas y gestión de defectos
Registrar ID, tipo, precondiciones, datos sintéticos, pasos, esperado, observado, estado (pendiente/aprobado/fallido/bloqueado), versión/commit, fecha, entorno, evidencia redactada, responsable y severidad. Plantilla: | ID | Caso | Esperado | Observado | Estado | Evidencia | Severidad |. Mantener backlog y repetir pruebas de regresión tras corrección. Crítico: fuga de datos, autorización rota, exposición de respuesta/cita inventada grave, corrupción, caída o incumplimiento de seguridad; alto: función esencial inaccesible, feedback incorrecto, cola/cancelación que deja recursos sin control, error jurídico material. Clasificar según impacto; no ocultar hallazgos. Datos reales, tokens y capturas sensibles fuera de Git.

## Criterios de aceptación por etapas
1. Desarrollo: pruebas unitarias críticas e integración determinista aprobadas, migraciones ejecutables en BD de prueba, configuración reproducible, modelos locales verificados, flujos manuales esenciales aprobados.
2. Piloto privado: los cuatro endpoints y UI funcionan, control de citas y abstención, seguridad/privacidad básica verificada, cero defectos críticos o altos conocidos sin resolver. Solo datos sintéticos/no identificables hasta revisión aplicable.
3. Publicación pública: cero defectos críticos o altos abiertos, todos los casos obligatorios anteriores aprobados y evidencia registrada; pruebas de carga y cancelación reales con límites/SLO acordados; piloto completado, correcciones y regresión; revisión jurídica/ética, aviso y canal de contacto real, purga/restauración, HTTPS y configuración segura verificados. Errores jurídicos materiales detectados bloquean publicación hasta resolverlos y repetir casos relacionados. El piloto no garantiza ausencia de errores. Decisión final documentada por titular; defectos menores aceptados explícitamente con mitigación. No publicar con un criterio bloqueante sin evidencia.
4. Investigación formal: seguir ADR-051/052, ejecutar benchmark separado con juicios expertos; reportar resultados aunque híbrida no supere semántica. No imponer superioridad como criterio funcional de publicación ni usar piloto como evidencia concluyente. Entrenamiento fuera del MVP.

## Ejecución inicial
Cuando existan tests e instalación reproducible, comandos orientativos desde raíz: uv run pytest -q; uv run ruff check .; uv run ruff format --check .; uv run pytest -m unit; uv run pytest -m integration. Los marcadores unit/integration requieren configuración previa; pruebas reales de Ollama y BD aislada bajo ejecución explícita. No se han ejecutado estos comandos. Configuración CI y herramientas específicas de carga se concretarán durante implementación. Sin nuevos endpoints, tablas ni dependencia de pruebas adicional aprobada.
