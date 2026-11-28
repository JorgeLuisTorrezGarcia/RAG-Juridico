# ADR-025 — Validación de citas y reintento único
Estado: aceptado · 2026-11-28.

Contexto: Qwen3 puede citar identificadores inexistentes aunque reciba instrucciones de fundamentación estricta. El backend debe impedir que una salida con referencias inválidas se publique.

Decisión: validar citas contra las fuentes enviadas; ante una referencia inválida, realizar como máximo un reintento automático de generación, informando el error al modelo y manteniendo el contexto y su mapa de fuentes. Validar la segunda salida; si sigue siendo inválida, descartarla y mostrar mensaje controlado. No eliminar solamente la referencia ni inventar una sustitución. No usar fallback externo. Ver [diseño del prompt](../architecture/15-legal-prompt.md).

Alternativas: descarte inmediato o eliminación de citas inválidas. Se adopta reintento acotado para permitir corrección sin ciclos indefinidos.

Consecuencias: máximo dos generaciones en esta política, aumento potencial de latencia, una única respuesta pública. Validar pertenencia no garantiza fidelidad jurídica. Se propone registrar intentos y fallo sin texto descartado sin filtrar; formato de persistencia, código HTTP, tiempo total y manejo de citas ausentes pendientes. Sin implementación ni pruebas.
