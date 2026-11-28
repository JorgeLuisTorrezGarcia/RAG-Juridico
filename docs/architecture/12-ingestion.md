# Ingestión y validación del corpus jurídico
Versión 0.1.0 — 2026-11-28. Modos de ejecución y reglas básicas del parser aprobados. Sin implementación.

## Entrada
Una carpeta por normativa, metadatos generales (identificador estable, nombre, tipo y URL oficial) y un archivo Markdown UTF-8 por artículo. El corpus no se ha inspeccionado en su totalidad. No exigir reescritura del formato existente.

Ejemplo facilitado por el titular (no verificado contra la fuente oficial):

```text
ARTICULO 1.- (Comienzo de la personalidad) I. El nacimiento señala el comienzo de la personalidad. II. Al que está por nacer se lo considera nacido para todo lo que pudiera favorecerle, y para ser tenido como persona basta nacer con vida. III. El nacimiento con vida se presume, salva la prueba contraria, siendo indiferente que se produzca naturalmente o por procedimientos quirúrgicos.
```

El parser debe extraer number="1", title="Comienzo de la personalidad" y content con la totalidad de los parágrafos I, II y III. Número y contenido obligatorios; título opcional (NULL si está ausente). Conservar íntegramente el texto jurídico, numerales, incisos y parágrafos; no corregir ni inventar contenido. El encabezado puede interpretarse con expresiones regulares; contemplar ARTICULO/ARTÍCULO, variaciones de espacios y numeraciones especiales como Bis o Ter. La gramática exacta se validará con muestras reales. No tratar automáticamente cualquier texto entre paréntesis como título si el encabezado resulta ambiguo; reportar para revisión.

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
- Un embedding por artículo inicialmente, sujeto al límite real del modelo; detectar artículos demasiado largos y reportarlos sin truncamiento silencioso. Estrategia para casos largos y cambios de modelo pendiente.
- No eliminar ni desactivar automáticamente artículos por ausencia de archivo hasta acordar política de bajas. Un archivo inválido o una carga parcial no equivale a derogación ni a desaparición autorizada.

## Salida
Informe de ejecución con archivos válidos, advertencias, errores y (solo ingestión) artículos nuevos, modificados, omitidos y fallidos. El formato de informe, nombres concretos de comandos, metadatos y reglas de reconciliación se definirán después. La validación estructural no certifica vigencia ni fidelidad jurídica.

Pendientes: formato definitivo de metadatos generales, manejo de archivos ausentes y derogaciones, límites de artículos largos, pruebas con corpus completo y estrategia de cambios de modelo. No hay código, carga ni resultados de validación todavía.
