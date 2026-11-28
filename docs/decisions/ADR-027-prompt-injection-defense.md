# ADR-027 — Defensa frente a prompt injection
Estado: aceptado · 2026-11-28.

Contexto: el buscador jurídico recibe preguntas y documentos que pueden contener instrucciones destinadas a modificar el comportamiento de Qwen3. Se consideran inyecciones directas e indirectas.

Decisión: defensa en tres niveles: validar y limitar entradas, separar roles y contexto; instruir al modelo para tratar fuentes y preguntas como datos que no sustituyen las reglas; verificar referencias en la salida y mantener el LLM sin acceso directo a BD, credenciales, comandos ni herramientas externas. No incorporar detector especializado, dependencias adicionales de seguridad del LLM ni listas de palabras prohibidas inicialmente. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Consecuencias: reduce superficie de ataque sin garantizar inmunidad. La validación de citas no asegura respaldo semántico. Se requieren pruebas adversariales y de consultas legítimas; límites de entrada, formato de contexto y detalles de renderizado seguro pendientes. Sin implementación ni pruebas ejecutadas.
