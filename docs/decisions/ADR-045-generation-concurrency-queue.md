# ADR-045 — Cola limitada y concurrencia de generación
Estado: aceptado · 2026-11-28.

## Contexto
Qwen3 se ejecutará localmente. Se consideraron ejecución secuencial sin cola, secuencial con cola limitada, paralelismo limitado y distribución entre instancias. Una generación a la vez reduce la presión inicial sobre los recursos, sin obligar a los usuarios a reintentar inmediatamente mientras haya capacidad de espera.

## Decisión
- Cola de espera limitada y configurable para las generaciones de Qwen3; inicialmente una generación simultánea.
- Configuración centralizada mediante Pydantic Settings; permitir ajustar el paralelismo después de mediciones.
- Comunicar espera real mediante SSE, sin porcentajes ni estimaciones inventadas. No bloquear innecesariamente la recuperación ni operaciones de feedback; no retener conexiones de BD durante espera o inferencia.
- No incorporar un intermediario externo de mensajería inicialmente; esta decisión ajusta la restricción previa de ausencia de colas en el alcance del MVP.

## Consecuencias y pendientes
Definir capacidad, tiempo máximo, disciplina y mecanismo de cola, coordinación entre procesos si corresponde, saturación y vencimientos, retirada de solicitudes abandonadas conforme a ADR-044 y contrato del evento SSE de espera. Verificar integración con servicios síncronos, límites del servidor y Ollama con pruebas de carga. No se aprueban valores adicionales, nuevos endpoints ni cambios de esquema. Sin implementación ni pruebas.
