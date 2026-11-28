# Diseño de la API REST

Versión 0.1.3 — alcance, rutas, separación de datos públicos y experimentales, vigencia del token y contratos de Feedback aprobados el 2026-11-28; contrato detallado de Consultation pendiente.

| Método | Ruta | Módulo | Responsabilidad |
|---|---|---|---|
| POST | /api/v1/consultations | Consultation | Ejecutar consulta independiente y generar respuesta. |
| PUT | /api/v1/consultations/{id}/feedback | Feedback | Crear o actualizar valoración de utilidad de respuesta. |
| PUT | /api/v1/consultations/{id}/articles/{result_id}/feedback | Feedback | Crear o actualizar valoración de relevancia de un resultado híbrido. |
| POST | /api/v1/consultations/{id}/impressions | Feedback (asignación propuesta) | Registrar resultados realmente mostrados por la interfaz. |

Solo Consultation y Feedback exponen endpoints públicos de negocio. Knowledge y Retrieval son internos; Ingestion se ejecuta por CLI. La consulta devuelve hasta 10 resultados híbridos, con los primeros 5 visibles inicialmente y hasta 5 artículos utilizados como contexto según presupuesto y orden híbrido ([ADR-029](../decisions/ADR-029-dynamic-context-budget.md)); desplegar los restantes mediante una invitación a revisar y valorar más artículos no necesita otro endpoint. Presentar los resultados en tarjetas debajo de la respuesta, con identificación de artículo, acceso a su texto íntegro, enlace oficial y valoración de relevancia ([ADR-035](../decisions/ADR-035-retrieved-article-cards.md)). No exponer resultados semánticos experimentales, historial de consultas ni administración de corpus.

## Separación de datos públicos y experimentales (aprobada)

Consultation recibe únicamente la pregunta. Su respuesta pública contiene el identificador de la consulta, respuesta generada, hasta 10 resultados híbridos, identificación de hasta 5 artículos usados como contexto y token temporal. No se exponen puntuaciones de similitud, tiempos de procesamiento, resultados semánticos ni configuración experimental; se conservan internamente para investigación. Los esquemas públicos de Pydantic serán explícitos y separados de los modelos ORM y registros experimentales. La respuesta generada se representará como texto Markdown dentro de la respuesta JSON de la API ([ADR-032](../decisions/ADR-032-markdown-output.md)); la vista la convertirá de forma segura a HTML. Los nombres de campos, tipos, límites y manejo de errores quedan pendientes de aprobación. La citación mediante identificadores temporales verificados por el backend se aprobó en [ADR-023](../decisions/ADR-023-source-identifiers.md); la presentación de citas numéricas clicables está aprobada en [ADR-033](../decisions/ADR-033-interactive-citations.md). El contrato detallado deberá transportar la correspondencia verificable entre cita y resultado híbrido exacto, sin nuevos endpoints aprobados.

## Progreso de consulta
La interfaz debe recibir transiciones reales de búsqueda, generación y verificación, conforme a [ADR-040](../decisions/ADR-040-consultation-progress.md). No entregar contenido no validado. SSE (text/event-stream) es el transporte aprobado conforme a [ADR-041](../decisions/ADR-041-sse-consultation-progress.md). Los eventos transportarán estados reales y un resultado final validado con datos JSON. Se aprueba utilizar fetch sobre el POST existente en vez de EventSource GET y los eventos searching, generating, validating, retrying, completed y error ([ADR-042](../decisions/ADR-042-sse-event-types.md)); organización lógica de payloads JSON aprobada en [ADR-043](../decisions/ADR-043-sse-json-payloads.md): progreso con identificador y etapa, completed con resultado público validado y token, error con código y mensaje seguro. Ante desconexión se prioriza detener búsqueda o generación cuando sea posible; conservar resultados completos ya persistidos y registrar únicamente datos mínimos de interrupción, sin almacenar respuestas parciales ni reanudar SSE ([ADR-044](../decisions/ADR-044-sse-disconnection-cancellation.md)). Esquemas exactos, negociación de contenido, catálogo de errores y mecanismo técnico de cancelación siguen pendientes. Se aprueba una cola limitada y configurable para generación, inicialmente una generación simultánea; informar espera real mediante SSE. Contrato del estado de espera, saturación, vencimiento y retirada de solicitudes abandonadas pendientes ([ADR-045](../decisions/ADR-045-generation-concurrency-queue.md)). El alcance actual de cuatro endpoints se mantiene.

## Autorización anónima

Token temporal por consulta, sin cuentas de usuario ni módulo completo de autenticación. Las tres operaciones de feedback y visualización requieren autorización vinculada a la consulta; validar también que cada result_id pertenece a dicha consulta y a su recuperación híbrida. Un UUID por sí solo no acredita autorización. No registrar tokens en logs ni incluirlos en URLs. Se aprueba un token firmado con vigencia inicial configurable de una hora (3600 segundos) desde su emisión, sin necesidad de una tabla adicional. Validar firma, expiración y asociación con la consulta en cada operación protegida. Al expirar no se aceptan nuevas valoraciones, modificaciones ni registros de visualización con ese token; se conservan las valoraciones previamente registradas conforme a la política de retención. El token se transmite en la cabecera Authorization: Bearer <feedback_token>. El formato, algoritmo de firma y detalles de gestión de claves quedan pendientes de diseño. Estos controles no impiden por sí solos el abuso o la generación automatizada de consultas; se mantienen los límites de solicitudes.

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
| 204 | Operación exitosa sin cuerpo (para los PUT, véase nota de compatibilidad HTTP). |
| 401 | Token ausente, inválido o expirado. |
| 403 | Token no autorizado para la consulta. |
| 404 | Recurso inexistente o resultado ajeno a la consulta autorizada. |
| 422 | Datos inválidos. |
| 429 | Límite de solicitudes superado. |
| 500 | Error interno. |

Nota de compatibilidad HTTP pendiente de revisión: si el PUT crea por primera vez el recurso de valoración, la semántica HTTP prescribe 201 Created; el contrato aprobado inicialmente propone 204 uniforme. Resolver esta distinción antes de implementar, sin alterar la regla de unicidad.

Pendientes: contrato JSON detallado de Consultation, formato y gestión de claves del token, detalle de medición de exposición, restricciones SQL de unicidad y transacciones, límites de solicitudes y acceso a documentación de infraestructura en producción. No se ha implementado la API.
