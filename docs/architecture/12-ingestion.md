# Ingestión y validación del corpus jurídico
Versión 0.1.3 — 2026-11-28. Modos de ejecución, reglas básicas del parser, formato JSON de metadatos, política de actualización y bajas y chunking por artículo completo aprobados. Sin implementación.

## Entrada
Una carpeta por normativa, un archivo metadata.json con metadatos generales (identificador estable, nombre, tipo y URL oficial) y un archivo Markdown UTF-8 por artículo. El corpus no se ha inspeccionado en su totalidad. No exigir reescritura del formato existente.

Ejemplo facilitado por el titular (no verificado contra la fuente oficial):

```text
ARTICULO 1.- (Comienzo de la personalidad) I. El nacimiento señala el comienzo de la personalidad. II. Al que está por nacer se lo considera nacido para todo lo que pudiera favorecerle, y para ser tenido como persona basta nacer con vida. III. El nacimiento con vida se presume, salva la prueba contraria, siendo indiferente que se produzca naturalmente o por procedimientos quirúrgicos.
```

El parser debe extraer number="1", title="Comienzo de la personalidad" y content con la totalidad de los parágrafos I, II y III. Número y contenido obligatorios; título opcional (NULL si está ausente). Conservar íntegramente el texto jurídico, numerales, incisos y parágrafos; no corregir ni inventar contenido. El encabezado puede interpretarse con expresiones regulares; contemplar ARTICULO/ARTÍCULO, variaciones de espacios y numeraciones especiales como Bis o Ter. La gramática exacta se validará con muestras reales. No tratar automáticamente cualquier texto entre paréntesis como título si el encabezado resulta ambiguo; reportar para revisión.

## Metadatos generales (formato aprobado)

Cada carpeta de normativa contiene un archivo obligatorio metadata.json en UTF-8. Se valida con Pydantic, sin bibliotecas adicionales de lectura JSON. Estructura mínima alineada con la tabla documents:

```text
corpus/
└── codigo_penal/
    ├── metadata.json
    ├── articulo_1.md
    └── articulo_2.md
```

Los nombres de los archivos de artículos son ilustrativos: el número jurídico se extrae del encabezado, no se impone un cambio de nombre a los archivos existentes.

```json
{
  "source_key": "codigo_penal",
  "name": "Código Penal",
  "type": "CODE",
  "official_url": "https://example.org/codigo-penal.pdf"
}
```

Ejemplo de estructura, no fuente jurídica real: reemplazar la URL de ejemplo por el enlace oficial auténtico del PDF correspondiente antes de ingerir. Los cuatro campos son obligatorios y no vacíos; source_key es la identidad estable y única de la normativa, independiente de cambios de nombre o de ruta de carpeta; name es su nombre visible; type identifica la clase de normativa; official_url debe ser una URL HTTP(S) de la fuente oficial. La validación sintáctica no certifica su oficialidad ni vigencia. El catálogo de valores de type puede ampliarse; CODE es un ejemplo. El sistema hereda la fuente para cada versión del artículo, conservando el enlace histórico; si cambia la fuente versionada, comparar también esos metadatos. Si falta metadata.json, contiene JSON inválido o campos obligatorios inválidos, reportar el error y omitir la normativa afectada en ingestión, sin desactivar artículos existentes. Rechazar conflictos de source_key entre carpetas antes de escribir. No almacenar secretos en el archivo.

No se requieren metadatos individuales adicionales ni se modifica el Markdown original. No se ha creado un corpus real ni verificado enlaces. Véase [ADR-017](../decisions/ADR-017-document-metadata-json.md).

## Modo validación (aprobado)
- Recorrer archivos, comprobar UTF-8, encabezado, campos obligatorios, metadatos e identidad del artículo dentro de la norma.
- Informar archivos válidos, títulos ausentes (advertencia no fatal), numeraciones duplicadas y errores de lectura o interpretación con ruta y motivo.
- No escribir en PostgreSQL ni generar embeddings; no modificar los archivos originales.
- Continuar revisando los demás archivos ante errores individuales. Las identidades duplicadas ambiguas no deben pasar como válidas sin resolver el conflicto.

## Modo ingestión (aprobado)
- Validar de nuevo los archivos seleccionados y procesar únicamente los válidos. Registrar errores y continuar con los demás cuando sea seguro; no inventar datos.
- Resolver documento y artículo por identidad estable; comparar hash SHA-256 de contenido y metadatos versionados relevantes.
- Para nuevos o modificados, generar embedding y persistir versión mediante Knowledge. Activar nueva versión y desactivar la anterior en una transacción; no sustituir la versión activa si falla generación o persistencia.
- Omitir sin cambios cuando sean compatibles el modelo y los parámetros de embeddings. Conservar versiones históricas.
- Un embedding por versión de artículo completo; aplicar la política de longitud descrita a continuación.
- No eliminar ni desactivar automáticamente artículos por ausencia de archivo. Un archivo inválido o una carga parcial no equivale a derogación ni a desaparición autorizada.

## Política de actualización y bajas (aprobada)

| Situación | Acción |
|---|---|
| Artículo nuevo | Crear identidad, generar embedding y persistir primera versión activa. |
| Artículo modificado | Generar embedding y nueva versión; desactivar la anterior y activar la nueva de forma atómica. |
| Artículo sin cambios | Omitir procesamiento si la versión activa, modelo y parámetros coinciden. |
| Archivo ausente | Mantener estado en BD; emitir advertencia cuando la comparación con una carpeta completa y válida permita detectar la ausencia. |
| Baja solicitada expresamente | Desactivar la versión activa mediante operación administrativa manual, sin borrar la identidad, versiones ni resultados históricos. |

La ausencia de un archivo, una carga parcial o un error de lectura no constituye una derogación. Antes de una baja jurídica, comprobar la fuente oficial y el alcance del cambio. Los resultados de consultas previas conservan la referencia a su versión exacta. Retrieval solo recupera versiones activas para nuevas consultas. La desactivación es una operación de gestión del corpus, no una declaración de vigencia legal.

Propuesta operativa para implementar: comando CLI administrativo explícito con source_key y número del artículo, revisión del objetivo y motivo de baja, confirmación antes de cambiar el estado y registro de la operación. No exponer endpoint público ni añadir tablas en esta decisión. Una repetición de la baja sobre un artículo ya inactivo no debe alterar el historial. La ingestión ordinaria no debe reactivar automáticamente artículos dados de baja; una reactivación requerirá autorización explícita. Acordar el mecanismo concreto y distinguir bajas de fallos de ingestión antes de implementar.

El modo validación sigue siendo estructural y no depende de consultar la BD. Las advertencias por archivos ausentes respecto de la BD corresponden a la reconciliación de una ingestión de alcance completo o a una comprobación administrativa de solo lectura que se diseñará por separado.

Véase [ADR-018](../decisions/ADR-018-article-lifecycle.md).

## Chunking por artículo completo (aprobado)

- Cada artículo constituye una unidad de recuperación y cada versión indexada tiene un solo embedding. No dividir por incisos, párrafos ni ventanas de tamaño fijo en el MVP. Conservar juntos número, título (si existe), cuerpo completo y sus subdivisiones jurídicas. No añadir tabla de chunks; el modelo existente de article_versions es suficiente.
- Comprobar la longitud de la entrada efectiva con el límite y tokenización reales del modelo de embeddings; no asumir que caracteres o palabras equivalen a tokens. Si la API admite control de truncamiento, desactivarlo y comprobar el resultado. Un artículo que exceda el límite debe reportarse para revisión, sin recortar ni fragmentar automáticamente, y sin persistir una versión incompleta. Si ya existe una versión activa, conservarla ante el fallo y advertirlo. La estrategia alternativa para excepciones se decidirá después de medir el corpus.
- Propuesta técnica de entrada al embedding: encabezado contextual con nombre de norma, número y título, seguido del cuerpo completo, sin modificar el texto jurídico almacenado. La serialización exacta y su versión, así como la incidencia de cambios de metadatos o modelo en el hash y reindexación, deberán definirse y probarse.
- La capacidad del modelo de embeddings es distinta del presupuesto de contexto del LLM. No garantizar que cinco artículos completos quepan en el prompt; definir una política separada de presupuesto de generación, sin omisiones silenciosas.
- Validación estructural sin inferencia: puede incluir diagnóstico de tamaños y, cuando exista un tokenizador compatible local, recuento de tokens; la comprobación definitiva de capacidad se realiza antes/durante la ingestión. No se ha medido el corpus ni verificado el modelo definitivo.

Véase [ADR-019](../decisions/ADR-019-article-level-chunking.md).

## Salida
Informe de ejecución con archivos válidos, advertencias, errores y (solo ingestión) artículos nuevos, modificados, omitidos y fallidos. El formato de informe, nombres concretos de comandos y reglas de reconciliación se definirán después. La validación estructural no certifica vigencia ni fidelidad jurídica.

Pendientes: detalles operativos de la reconciliación y baja/reactivación explícitas, límites de artículos largos, pruebas con corpus completo y estrategia de cambios de modelo. No hay código, carga ni resultados de validación todavía.
