# Diseño de la API REST

Versión 0.1.2 — alcance, rutas, separación de datos públicos y experimentales y vigencia del token aprobados el 2026-11-28; contratos detallados pendientes.

| Método | Ruta | Módulo | Responsabilidad |
|---|---|---|---|
| POST | /api/v1/consultations | Consultation | Ejecutar consulta independiente y generar respuesta. |
| PUT | /api/v1/consultations/{id}/feedback | Feedback | Crear o actualizar valoración de utilidad de respuesta. |
| PUT | /api/v1/consultations/{id}/articles/{result_id}/feedback | Feedback | Crear o actualizar valoración de relevancia de un resultado híbrido. |
| POST | /api/v1/consultations/{id}/impressions | Feedback (asignación propuesta) | Registrar resultados realmente mostrados por la interfaz. |

Solo Consultation y Feedback exponen endpoints públicos de negocio. Knowledge y Retrieval son internos; Ingestion se ejecuta por CLI. La consulta devuelve hasta 10 resultados híbridos, con los primeros 5 visibles inicialmente y utilizados como contexto; desplegar los restantes no necesita otro endpoint. No exponer resultados semánticos experimentales, historial de consultas ni administración de corpus.

## Separación de datos públicos y experimentales (aprobada)

Consultation recibe únicamente la pregunta. Su respuesta pública contiene el identificador de la consulta, respuesta generada, hasta 10 resultados híbridos, identificación de hasta 5 artículos usados como contexto y token temporal. No se exponen puntuaciones de similitud, tiempos de procesamiento, resultados semánticos ni configuración experimental; se conservan internamente para investigación. Los esquemas públicos de Pydantic serán explícitos y separados de los modelos ORM y registros experimentales. Los nombres de campos, tipos, límites y manejo de errores quedan pendientes de aprobación.

## Autorización anónima

Token temporal por consulta, sin cuentas de usuario ni módulo completo de autenticación. Las tres operaciones de feedback y visualización requieren autorización vinculada a la consulta; validar también que cada result_id pertenece a dicha consulta y a su recuperación híbrida. Un UUID por sí solo no acredita autorización. No registrar tokens en logs ni incluirlos en URLs. Se aprueba un token firmado con vigencia inicial configurable de una hora (3600 segundos) desde su emisión, sin necesidad de una tabla adicional. Validar firma, expiración y asociación con la consulta en cada operación protegida. Al expirar no se aceptan nuevas valoraciones, modificaciones ni registros de visualización con ese token; se conservan las valoraciones previamente registradas conforme a la política de retención. El formato, algoritmo de firma, transmisión y detalles de gestión de claves quedan pendientes de diseño. Estos controles no impiden por sí solos el abuso o la generación automatizada de consultas; se mantienen los límites de solicitudes.

## Convenciones

JSON, recursos en plural, prefijo /api/v1, validación Pydantic, documentación OpenAPI/Swagger durante desarrollo. PUT crea o reemplaza la valoración única por respuesta o resultado; repetir la misma valoración no duplica registros. Las visualizaciones deben poder repetirse sin alterar la fecha de primera exposición; el contrato y la forma de medir exposición quedan pendientes. No confundir entrega de resultados al navegador con visualización efectiva ni con lectura. La ausencia de valoración no implica irrelevancia.

Pendientes: esquemas de entrada/salida, campos obligatorios, errores y códigos HTTP, formato, transmisión y gestión de claves del token, reglas de exposición, validación, límites de solicitudes y política de acceso a documentación de infraestructura en producción. No se ha implementado la API.
