# ADR-053 — Estrategia de pruebas y aceptación del MVP
Estado: aceptado · 2026-11-28.

Decisión: combinar cinco niveles: unitarias Pytest; integración y extremo a extremo con FastAPI/PostgreSQL/pgvector/Ollama; manuales por el titular con Postman y navegador; rendimiento y seguridad; piloto jurídico/usabilidad con 3–5 personas del ámbito legal. Mantener separado el protocolo formal de investigación ADR-051/052. Registrar casos, resultados, evidencia y defectos; automatizar lógica crítica sin exigir automatización total de UI. La publicación exige pruebas reales, ausencia de defectos críticos/altos abiertos, corrección de hallazgos jurídicos materiales, privacidad, seguridad y revisión del titular. Fijar objetivos de latencia tras mediciones de hardware y piloto, no inventar rendimiento.

Consecuencias: plan documentado, ejecución, herramientas concretas, reclutamiento y resultados pendientes. No se añaden endpoints ni tablas. Ver [plan de pruebas y criterios de aceptación](../architecture/16-testing-acceptance.md).
