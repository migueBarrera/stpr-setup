# Guided Plan Workflow For Incremental Changes

Usar estos prompts cuando el proyecto ya existe conceptualmente y se quiere obtener un `Plan` compacto para un cambio mediante la ruta guiada.

**Ruta del template:** En este repositorio, "template/" significa **`.stpr/template/`**. Usar siempre esa ruta al leer o copiar archivos de referencia.

**Fuente de verdad:** La referencia de estructura y convenciones es **`.stpr/template/README.md`** antes de elegir un módulo de referencia. El contrato técnico obligatorio es **`.stpr/template/STPR_INVARIANTS.md`**.

**Estilo de respuesta esperado:** Las respuestas finales deben ser explícitas para evitar assumptions ocultas, pero no necesitan repetir la misma decisión en múltiples secciones cuando una sección ya la hace implementation-safe.

## Shared Conventions

- **Template:** `.stpr/template/` contiene las referencias canónicas. Si el cambio introduce flujos transaccionales, definir el módulo transaccional explícitamente en el plan y seguir `.stpr/template/STPR_INVARIANTS.md`.
- **Referencias canónicas:** Usar `.stpr/template/README.md` para mapear cada módulo afectado a la referencia canónica antes de implementar.
- **Clasificación de módulos:** Antes de generar código, clasificar cada módulo afectado. Usar `.stpr/template/STPR_INVARIANTS.md` cuando la clasificación no sea obvia.
- **Convenciones del skeleton:** Preservar por defecto las convenciones existentes de runtime y entorno de tests. Solo sobrescribirlas cuando el cambio las modifica explícitamente.

## Prompt 1: Change Discovery To Plan

```text
Quiero proponer un cambio para un proyecto existente (<STACK>) construido desde este skeleton.

Hazme solo las preguntas necesarias para definir el cambio.

Debes preguntar sobre:
1. Nombre del cambio
2. Objetivo del cambio
3. Alcance del cambio:
   - módulos nuevos introducidos (<TIPOS_DEL_STACK: p. ej. pantallas, viewmodels, servicios, repositorios, controladores...>)
   - módulos existentes afectados (a través de las capas <CAPAS_DEL_STACK>)
4. Conceptos principales introducidos o cambiados
5. Capabilities nuevas o modificadas, incluyendo las operaciones o API endpoints exactos afectados cuando el cambio toque comportamiento de API
6. Reglas de negocio introducidas o cambiadas
7. Estado y mutabilidad afectados (estado de UI, caches de repositorio, etc.)
8. Visibilidad/auth de cada operación afectada cuando el cambio toque comportamiento de API
9. Clasificación de cada módulo afectado (<CAPAS>; backed por template o por skeleton)
10. Referencia canónica de template para cada capability o módulo afectado
11. Identificadores de negocio únicos afectados y si cada uno es mutable o inmutable, client-supplied o system-generated
12. Primary keys técnicas para cada entidad nueva solo cuando afecten al diseño de persistencia
13. Semántica de relaciones persistidas cuando introduzcan handling especial
14. Estrategia de generación de identificadores para cada identificador nuevo o cambiado
15. Expectativas de seed y test bootstrap solo si el cambio las modifica o depende de ellas materialmente
16. Entorno, auth contract, estrategia de credenciales o prerequisitos de ejecución local solo si el cambio los modifica materialmente
17. Items fuera de alcance

No vuelvas a preguntar por decisiones a nivel de proyecto (DI, framework, arquitectura global) salvo que este cambio las modifique.

Tras responder, genera dos artifacts:

1. `.stpr/work/changes/<change-slug>/plan.md`
2. `.stpr/work/changes/<change-slug>/tasks.md`

<UBICACION_ALTERNATIVA_PLAN: adaptar la ruta si el proyecto usa otra, p. ej. `.stpr/plan/proposal-<slug>.md`>

`plan.md` debe ser compacto y functional-first. Mantener detalle técnico solo cuando cambia arquitectura, semántica de repositorio, reglas de mutación o estrategia de tests.

`plan.md` debe usar estas secciones, en este orden:
1. Change Summary
2. Scope
3. Main Concepts
4. Module Classification
5. Canonical Template Mapping
6. State And Mutability
7. Endpoints And Visibility
8. Business Rules
9. Technical Decisions
10. Seed And Test Bootstrap
11. Implementation Constraints
12. Minimum Test Coverage
13. Review Checkpoints

`tasks.md` debe:
- ser ordered e implementation-oriented
- incluir test tasks
- para cambios que corrigen comportamiento, incluir una tarea de validación RED/GREEN: ejecutar los tests nuevos contra el código sin el fix primero (deben fallar y reproducir el síntoma reportado), y re-ejecutarlos en verde tras aplicar el fix
- cuando el cambio elimine, renombre o consolide un símbolo público, incluir una tarea de censo: un grep del símbolo eliminado devuelve 0 referencias en fuentes main Y test, ejecutada en tiempo de implementación
- incluir seed/bootstrap tasks cuando aplique
- incluir una tarea de review por capability
- incluir un checkpoint de mantenimiento del artifact: marcar cada checkbox ejecutado en `tasks.md` como completado en tiempo de ejecución
- incluir una tarea de verificación de la suite completa de tests
- mantener el detalle operativo fuera de `plan.md`

Reglas importantes:
- Usar `.stpr/template/README.md`, `.stpr/template/STPR_INVARIANTS.md` y <CONVENCIONES: copilot-instructions.md / AGENTS.md> como fuente de verdad.
- No redeclarar arquitectura ya fijada por esos archivos.
- Pedir clarificación si las respuestas entran en conflicto con el template, las invariantes o las reglas de clasificación de módulos.
- Pedir clarificación si las respuestas entran en conflicto con convenciones del skeleton y no autorizan explícitamente el override.
- Producir los artifacts sin assumptions ocultas.
- No crear estos artifacts de work fuera de la ruta indicada.
```

## Prompt 2: Change Plan To Implementation

```text
Basándote en el plan y tasks aprobados, implementa el cambio.

1. Lee el plan primero (fuente de decisiones de ejecución).
2. Lee tasks segundo (implementa en orden).
3. Lee `.stpr/template/README.md` para seleccionar la referencia canónica.
4. Lee `.stpr/template/STPR_INVARIANTS.md` para respetar boundaries y reglas.
5. Declara el mapping: `Módulo -> referencia canónica -> tipo -> tests a crear`.
6. Implementa slice por slice, con verificación tras cada slice (<COMANDOS_VERIFICACION>).

Reglas:
- No expandir scope más allá del plan aprobado.
- No crear ni cambiar ramas sin confirmación del mantenedor.
- Seguir las referencias canónicas y las invariantes activas.
- Si una verificación falla, fixar el fallo o registrar el gap bloqueante antes de continuar.
- Si las verificaciones pasan, continuar automáticamente al siguiente slice.
- Marca cada tarea completada en tasks.md a medida que se ejecuta.
```

## Prompt 3: Change Finalization

```text
Ejecuta la revisión de ejecución (`.stpr/review/execution-review.md`) sobre el cambio implementado.

1. Audita el estado actual del repositorio contra el template, las invariantes y los artifacts del plan.
2. Verifica con `.stpr/review/CHECKLIST_REVISION.md`.
3. No fixes directamente salvo que se pida explícitamente.
4. Evalúa solo el estado actual.
5. Propón mejoras concretas en los artifacts fuente para desviaciones detectadas.
```

## Cuándo usar cada ruta

- **Ruta guiada (este documento):** cuando hay ambigüedad o el cambio puede disparar <TOUCH_AND_MIGRATE / política legacy del proyecto>.
- **Ruta directa (`proposal-change-template.md`):** cuando el cambio ya está claro y se quiere control manual más tight.
