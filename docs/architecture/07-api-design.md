# Diseño de la API REST

Versión 0.1.5 — alcance, rutas, separación de datos públicos y experimentales, vigencia del token y contratos de Feedback aprobados el 2026-11-28; contrato detallado de Consultation definido en ADR-047.

| Método | Ruta | Módulo | Responsabilidad |
|---|---|---|---|
| POST | /api/v1/consultations | Consultation | Ejecutar consulta independiente y generar respuesta. |
| PUT | /api/v1/consultations/{id}/feedback | Feedback | Crear o actualizar valoración de utilidad de respuesta. |
| PUT | /api/v1/consultations/{id}/articles/{result_id}/feedback | Feedback | Crear o actualizar valoración de relevancia de un resultado híbrido. |
| POST | /api/v1/consultations/{id}/impressions | Feedback (asignación propuesta) | Registrar resultados realmente mostrados por la interfaz. |

Solo Consultation y Feedback exponen endpoints públicos de negocio. Knowledge y Retrieval son internos; Ingestion se ejecuta por CLI. La consulta devuelve hasta 10 resultados híbridos, con los primeros 5 visibles inicialmente y hasta 5 artículos utilizados como contexto según presupuesto y orden híbrido ([ADR-029](../decisions/ADR-029-dynamic-context-budget.md)); desplegar los restantes mediante una invitación a revisar y valorar más artículos no necesita otro endpoint. Presentar los resultados en tarjetas debajo de la respuesta, con identificación de artículo, acceso a su texto íntegro, enlace oficial y valoración de relevancia ([ADR-035](../decisions/ADR-035-retrieved-article-cards.md)). No exponer resultados semánticos experimentales, historial de consultas ni administración de corpus.

## Separación de datos públicos y experimentales (aprobada)

Consultation recibe únicamente la pregunta. Su respuesta pública contiene el identificador de la consulta, respuesta generada, hasta 10 resultados híbridos, identificación de hasta 5 artículos usados como contexto y token temporal. No se exponen puntuaciones de similitud, tiempos de procesamiento, resultados semánticos ni configuración experimental; se conservan internamente para investigación. Los esquemas públicos de Pydantic serán explícitos y separados de los modelos ORM y registros experimentales. La respuesta generada se representará como texto Markdown dentro de la respuesta JSON de la API ([ADR-032](../decisions/ADR-032-markdown-output.md)); la vista la convertirá de forma segura a HTML. Los campos, tipos, límites y errores se definen en ADR-047, más abajo. La citación mediante identificadores temporales verificados por el backend se aprobó en [ADR-023](../decisions/ADR-023-source-identifiers.md); la presentación de citas numéricas clicables está aprobada en [ADR-033](../decisions/ADR-033-interactive-citations.md). El contrato detallado deberá transportar la correspondencia verificable entre cita y resultado híbrido exacto, sin nuevos endpoints aprobados.

## Progreso de consulta
La interfaz debe recibir transiciones reales de búsqueda, generación y verificación, conforme a [ADR-040](../decisions/ADR-040-consultation-progress.md). No entregar contenido no validado. SSE (text/event-stream) es el transporte aprobado conforme a [ADR-041](../decisions/ADR-041-sse-consultation-progress.md). Los eventos transportarán estados reales y un resultado final validado con datos JSON. Se aprueba utilizar fetch sobre el POST existente en vez de EventSource GET y los eventos searching, generating, validating, retrying, completed y error ([ADR-042](../decisions/ADR-042-sse-event-types.md)); organización lógica de payloads JSON aprobada en [ADR-043](../decisions/ADR-043-sse-json-payloads.md): progreso con identificador y etapa, completed con resultado público validado y token, error con código y mensaje seguro. Ante desconexión se prioriza detener búsqueda o generación cuando sea posible; conservar resultados completos ya persistidos y registrar únicamente datos mínimos de interrupción, sin almacenar respuestas parciales ni reanudar SSE ([ADR-044](../decisions/ADR-044-sse-disconnection-cancellation.md)). Esquemas, negociación y errores definidos en ADR-047; mecanismo técnico de cancelación pendiente. Se aprueba una cola limitada y configurable para generación, inicialmente una generación simultánea; informar espera real mediante SSE. Política inicial de espera, saturación y vencimiento definida en ADR-046 y contrato de estado queued en ADR-047; mecanismo técnico de retirada pendiente ([ADR-045](../decisions/ADR-045-generation-concurrency-queue.md)). El alcance actual de cuatro endpoints se mantiene.

## Autorización anónima

Token temporal por consulta, sin cuentas de usuario ni módulo completo de autenticación. Las tres operaciones de feedback y visualización requieren autorización vinculada a la consulta; validar también que cada result_id pertenece a dicha consulta y a su recuperación híbrida. Un UUID por sí solo no acredita autorización. No registrar tokens en logs ni incluirlos en URLs. Se aprueba un token firmado con vigencia inicial configurable de una hora (3600 segundos) desde su emisión, sin necesidad de una tabla adicional. Validar firma, expiración y asociación con la consulta en cada operación protegida. Al expirar no se aceptan nuevas valoraciones, modificaciones ni registros de visualización con ese token; se conservan las valoraciones previamente registradas conforme a la política de retención. El token se transmite en la cabecera Authorization: Bearer <feedback_token>. JWT HS256, claims, verificación y gestión de clave definidos en ADR-049. Estos controles no impiden por sí solos el abuso o la generación automatizada de consultas; se mantienen los límites de solicitudes.

## Convenciones

JSON, recursos en plural, prefijo /api/v1, validación Pydantic, documentación OpenAPI/Swagger durante desarrollo. PUT crea o reemplaza la valoración única por respuesta o resultado; repetir la misma valoración no duplica registros. Las visualizaciones pueden repetirse sin alterar la fecha de primera exposición (displayed_at); los detalles técnicos de medición en el navegador quedan pendientes. No confundir entrega de resultados al navegador con visualización efectiva ni con lectura. La ausencia de valoración no implica irrelevancia.

## Contratos de Feedback (aprobados)

Las tres operaciones requieren Authorization: Bearer <feedback_token> y Content-Type: application/json. Validar firma, vigencia y asociación del token con la consulta. No incluir el token en URLs ni logs.

### PUT /api/v1/consultations/{id}/feedback

```json
{"is_useful": true}
```

Booleano obligatorio: true (útil) o false (no útil). Crear o actualizar la valoración única en answer_feedback. Repetir no duplica registros. La interfaz muestra dos opciones de utilidad, guarda automáticamente al seleccionar o cambiar y confirma solo tras éxito del servidor (ADR-038). Ausencia de valoración no equivale a false.

### PUT /api/v1/consultations/{id}/articles/{result_id}/feedback

```json
{"is_relevant": true}
```

Booleano obligatorio: true (relevante) o false (irrelevante). Crear o actualizar la valoración única en article_feedback. result_id debe corresponder a un resultado híbrido de la consulta autorizada y conserva el vínculo con la versión exacta del artículo. No evaluado es ausencia de registro, no false. La interfaz enviará el PUT automáticamente al seleccionar o cambiar la valoración, sin botón adicional; solo confirmará guardado tras éxito del servidor (ADR-037). No habrá comentarios, estrellas ni escalas numéricas en el MVP.

### POST /api/v1/consultations/{id}/impressions

```json
{"result_ids": [101, 102, 103]}
```

La interfaz informa automáticamente de los resultados visibles en pantalla, no solo recibidos o desplegados. Validar pertenencia de todos los identificadores a la consulta y recuperación híbrida. Actualizar retrieval_results.displayed_at únicamente si todavía es nulo, usando tiempo del servidor; conservar la primera fecha. No requiere tabla adicional. Una impresión es una señal de exposición reportada por el cliente, no prueba de lectura. Umbral inicial aprobado: al menos 50 % de la tarjeta visible durante un segundo continuo mediante IntersectionObserver (ADR-036). La agrupación, reintentos y tratamiento del detalle panel/modal quedan pendientes.

### Códigos HTTP de Feedback

| Código | Significado |
|---|---|
| 201 | PUT crea una valoración por primera vez, sin cuerpo. |
| 204 | PUT modifica/repite una valoración o POST registra impresiones, sin cuerpo. |
| 401 | Token ausente, inválido o expirado. |
| 403 | Token no autorizado para la consulta. |
| 404 | Recurso inexistente o resultado ajeno a la consulta autorizada. |
| 422 | Datos inválidos. |
| 429 | Límite de solicitudes superado. |
| 500 | Error interno. |

Compatibilidad HTTP resuelta en ADR-047: 201 al crear, 204 al modificar o repetir.

Pendientes: implementación y pruebas de tokens y cuotas, detalle de medición de exposición y verificación de restricciones SQL y transacciones. Documentación interactiva deshabilitada en producción pública. No se ha implementado la API.

## Contrato definitivo de diseño de Consultation (ADR-047)

POST /api/v1/consultations con Content-Type: application/json y Accept: text/event-stream (se acepta también */* o ausencia de Accept; un tipo explícitamente incompatible devuelve 406). Solo respuesta SSE de éxito, sin variante JSON convencional. La interfaz usa fetch, no EventSource. El objeto de entrada contiene únicamente question, string estricto, recortado, de 1 a 2000 caracteres Unicode; rechazar campos extra y texto vacío. Límite inicial de cuerpo 16 KiB aplicado antes de deserializar, configurable. Ejemplo:

```json
{"question":"¿Qué establece la normativa sobre esta consulta?"}
```

Respuesta HTTP 200 con Content-Type: text/event-stream; charset=utf-8, Cache-Control: no-store y sin buffering del proxy. Cada evento se separa por línea vacía; serializar JSON UTF-8. Emitir comentario SSE de mantenimiento cada 15 segundos de inactividad mientras la conexión permanezca abierta; no representa avance. No emitir id para reanudación ni retry automático. El adaptador debe detectar desconexión y mantener los servicios de negocio síncronos; validar latidos, cancelación, protección del pool de hilos y buffering con pruebas.

Eventos de progreso: searching, queued, generating, validating, retrying. Cada data contiene query_id (UUID) y stage (igual al nombre del evento). queued solo si debe esperar por cupo; no enviar posición o ETA. No emitir etapas no ejecutadas. completed y error son terminales; una desconexión puede impedir su entrega. Si faltan fuentes, completed entrega abstención controlada sin generar; citas inválidas permiten un solo reintento, y si persisten se descarta el contenido y se emite error. No emitir tokens provisionales.

```text
event: queued
data: {"query_id":"00000000-0000-4000-8000-000000000001","stage":"queued"}

```

completed contiene query_id (UUID), answer (Markdown validado y filtrado), articles (lista de hasta diez resultados híbridos en orden original), citations (lista de hasta cinco correspondencias efectivamente citadas, sin duplicados) y feedback_token (cadena opaca para el cliente, vigente una hora desde emisión, salvo configuración). Cada artículo contiene result_id (entero positivo seguro para JavaScript), document_name, article_number (string), title (string o null), content (texto íntegro), source_url (HTTP/HTTPS validada del corpus), used_as_context (booleano). El número visible de cita se deriva de source_id F1…F5, no del rank original; F1…Fn se asignan en orden híbrido de los artículos efectivamente incluidos. Mantener marcadores [F1] en Markdown y convertir únicamente marcadores validados a controles [1] mediante renderizado seguro, sin interpretar código ni HTML arbitrario. El mapa usa source_id, number y result_id; cada referencia debe corresponder a una versión exacta incluida en contexto, y el mismo identificador repetido conserva destino. No exponer métricas, embeddings, estrategias experimentales ni URLs creadas por el modelo. Los IDs BIGINT públicos se comprueban contra el máximo entero seguro de JavaScript (9007199254740991); si se supera, no emitir un ID redondeado y revisar el contrato. Los IDs se conservan como enteros también en Feedback. Ejemplo ficticio:

```json
{"query_id":"00000000-0000-4000-8000-000000000001","answer":"La fuente consultada establece lo siguiente [F1].","articles":[{"result_id":101,"document_name":"Norma de ejemplo","article_number":"1","title":null,"content":"Texto ilustrativo, no normativo.","source_url":"https://example.org/norma.pdf","used_as_context":true}],"citations":[{"source_id":"F1","number":1,"result_id":101}],"feedback_token":"token-ilustrativo"}
```

Persistir el resultado validado antes de completed y emitir token únicamente al éxito. Para abstención, answer contiene el mensaje controlado y citations puede ser vacío. La cancelación mantiene la política ADR-044: resultados completos persistidos se conservan; interrupciones registran métricas operativas mínimas (identificador, etapa, motivo y duración, sin texto ni token) en registro operativo estructurado, sin forzar la inserción de una pregunta en queries. No añadir estados de BD por esta decisión.

Antes de iniciar el flujo, error HTTP JSON {"code":"...","message":"...","query_id":null} (query_id puede ser UUID si ya está asignado). Después de iniciar SSE, error con el mismo objeto, sin cambiar HTTP 200. No devolver trazas, excepciones crudas, entrada sensible ni errores Pydantic con datos de entrada. Catálogo inicial:

| HTTP previo al flujo | code | Uso |
|---|---|---|
| 406 | NOT_ACCEPTABLE | Accept incompatible |
| 413 | REQUEST_TOO_LARGE | Cuerpo supera límite |
| 415 | UNSUPPORTED_MEDIA_TYPE | Formato no JSON |
| 422 | INVALID_QUESTION | Entrada inválida |
| 429 | RATE_LIMITED | Límite de solicitudes (ADR-048) |
| 503 | SERVER_BUSY | Admisión saturada |
| 500 | PROCESSING_ERROR | Fallo inesperado |

En el flujo SSE: QUEUE_FULL, QUEUE_TIMEOUT, EMBEDDING_TIMEOUT, GENERATION_TIMEOUT, RETRIEVAL_ERROR, GENERATION_ERROR, INVALID_CITATIONS, PROCESSING_ERROR. Mensajes breves, seguros y en español; los timeouts de inferencia y búsqueda no son el tiempo máximo total de consulta. No reintentar el POST automáticamente. Mantener los cuatro endpoints públicos acordados. Contratos Pydantic separados de ORM; documentar la respuesta SSE y los errores en OpenAPI y probar secuencias y tipos.

Ajuste de compatibilidad HTTP de Feedback: PUT devuelve 201 Created sin cuerpo si crea por primera vez la valoración, 204 si reemplaza o repite; POST de impresiones devuelve 204. El frontend acepta ambos éxitos y confirma solo después de respuesta exitosa. No cambia autorización, unicidad ni posibilidad de modificar feedback.

## Protección y privacidad (ADR-048 a ADR-050)
Cuotas de consulta 3/min y 15/h por red, 12/min globales, máximo 2 en curso por red. Feedback/impresiones 30/min por consulta autorizada y 120/min por red; HTTP 429 y Retry-After cuando calculable. La admisión global conserva 503 por capacidad. Token JWT HS256 de una hora, iss/aud/sub/iat/exp/scope obligatorios, validación de pertenencia y firma; solo en memoria del navegador. Filtrar pregunta antes de inferencia y respuesta antes de entregar/persistir; no almacenar originales. Ver [seguridad](../decisions/ADR-048-security-rate-limiting.md), [token](../decisions/ADR-049-feedback-token-signing.md) y [privacidad](../decisions/ADR-050-privacy-retention.md).
