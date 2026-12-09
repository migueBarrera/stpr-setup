---
description: Iniciar o continuar un ciclo STPR (Skeleton-Template-Plan-Review) para un cambio en el proyecto <NOMBRE_PROYECTO>.
---

# Iniciar ciclo STPR

Guía el ciclo completo de STPR para un cambio en el proyecto **<NOMBRE_PROYECTO>** (<STACK: lenguaje, frameworks, arquitectura>).

## Contexto

STPR significa:

- **S**keleton — el propio repositorio es el skeleton (ver `.stpr/README.md > Skeleton`)
- **T**emplate — referencias canónicas bajo <RUTA_REFERENCIAS> (ver `.stpr/template/README.md`)
- **P**lan — artifacts bajo <UBICACION_PLAN> (ver `.stpr/plan/proposal-change-template.md`)
- **R**eview — checklist en `.stpr/review/CHECKLIST_REVISION.md`

Principio central: el humano decide, la IA ejecuta, los tests y la revisión validan.

## Fuentes de verdad (leer antes de empezar)

1. `.stpr/README.md` — visión general del método y estado del proyecto
2. `.stpr/template/README.md` — mapa de referencias canónicas
3. `.stpr/template/STPR_INVARIANTS.md` — reglas no negociables de arquitectura, testing y stop cases
4. `.github/copilot-instructions.md` — convenciones del proyecto
5. <EXTRA_FUENTES: docs de template adicionales, skills complementarias con rutas>

## Approval Gates Between Phases

El ciclo STPR tiene **cuatro fases**: Plan → Implementación → Execution Review → Pull Request Review.

**Entre cada fase hay un gate de aprobación manual**: la IA debe parar al final de cada fase, presentar un resumen al mantenedor y esperar confirmación explícita antes de avanzar.

| Transición | Gate | Qué debe presentar la IA |
|---|---|---|
| Plan → Implementación | El mantenedor revisa el plan | Resumen del plan: alcance, decisiones clave, tareas |
| Implementación → Execution Review | El mantenedor confirma que el código está listo | Resumen de slices implementados, verificaciones ejecutadas y resultados |
| Execution Review → PR Review (o cierre) | El mantenedor decide abrir PR o pedir fixes | Hallazgos bloqueantes y no bloqueantes |

- La IA **no puede saltarse un gate** ni avanzar automáticamente de fase.
- Dentro de la misma fase (p. ej. entre slices de implementación), la IA continúa automáticamente si las verificaciones pasan. Los gates solo aplican entre fases distintas.
- Usar `vscode_askQuestions` para pedir la confirmación explícita en cada gate.

## Flujo

### Paso 0 — Determinar fase del ciclo

Identificar en qué fase está el cambio:

1. **Si el usuario describe un cambio nuevo** (no hay plan previo en <UBICACION_PLAN>): ir al **Paso 1: Plan**
2. **Si ya existe plan y tasks pero el código no está implementado**: ir al **Paso 2: Implementación**
3. **Si el código está implementado y verificado pero falta la revisión pre-PR**: ir al **Paso 3: Execution Review**
4. **Si el PR ya está abierto y falta la revisión de merge**: ir al **Paso 4: Pull Request Review**

### Paso 1 — Plan

El objetivo es cerrar todas las decisiones antes de generar código.

<RUTAS_PLAN: describe aquí la ruta guiada (`.stpr/plan/change.md`, prompts de discovery numerados) y/o la ruta directa (`.stpr/plan/proposal-change-template.md`), según la configuración del proyecto>

#### Reglas del Plan

- El plan debe usar las secciones obligatorias en orden (ver `<doc de ruta>`)
- `tasks` debe ser ordered, implementation-oriented, incluir test tasks, <tipos de tarea propios del stack: DI/routing/migración/seed> y review tasks
- No generar artifacts si hay items mandatorios sin resolver
- Consultar `.stpr/TECH_DEBT.md` antes de definir alcance (si existe el registro)
- <POLITICA_MIGRACION: p. ej. touch-and-migrate, migración legacy — si aplica, declarar aquí la regla bloqueante>
- No generar código antes de que el plan esté completo y confirmado

#### 🔒 Gate: Plan → Implementación

1. Presentar un resumen del plan al mantenedor: alcance, decisiones clave, lista de tareas.
2. Usar `vscode_askQuestions`: "¿Apruebas el plan para empezar la implementación?" con opciones [Aprobar y continuar / Modificar plan / Cancelar].
3. **No generar código hasta recibir aprobación explícita.**

### Paso 2 — Implementación

1. Leer el plan primero (source de decisiones de ejecución)
2. Leer tasks segundo (implementar en orden)
3. Leer `.stpr/template/README.md` para seleccionar la referencia canónica
4. Leer `.stpr/template/STPR_INVARIANTS.md` para respetar boundaries y reglas
5. Declarar el mapping: `Módulo -> referencia canónica -> tipo -> tests a crear`
6. Implementar slice por slice, con verificación tras cada slice

#### Reglas de implementación

<REGLAS_IMPLEMENTACION: reglas de capas, rutas de código nuevo, prohibiciones, naming, DI, comentarios de IA, fakes sobre mocks... adaptadas al stack>

#### Verificación

<VERIFICACIONES: comandos EXACTOS de build, tests, lint, y acciones como get_errors sobre archivos clave>

#### 🔒 Gate: Implementación → Execution Review

1. Presentar un resumen: slices implementados, verificaciones ejecutadas (build, tests, lint) y resultados.
2. Usar `vscode_askQuestions`: "¿Está el código listo para el Execution Review?" con opciones [Continuar a review / Arreglar antes / Cancelar].
3. **No empezar la review hasta recibir aprobación explícita.**

### Paso 3 — Execution Review

Ejecutar `.stpr/review/execution-review.md`.

1. Auditar el estado actual del repositorio contra:
   - `.stpr/template/`
   - `.stpr/template/STPR_INVARIANTS.md`
   - Los artifacts de plan cuando existan
2. Verificar con `.stpr/review/CHECKLIST_REVISION.md`
3. No fixar directamente en este paso salvo que se pida explícitamente
4. Evaluar solo el estado actual (no estados intermedios ni históricos)
5. Si se encuentran desviaciones:
   - Identificar si el problema es del template, invariants, plan artifacts, prompts o review
   - Explicar qué artifact fuente debería haber prevenido el issue
   - Proponer mejoras concretas en esos artifacts

#### Checks específicos de arquitectura

<CHECKS_REVIEW: checks concretos del stack — boundaries de capas, registros DI/routing, política de migración, convenciones de tests, etc.>

#### 🔒 Gate: Execution Review → Pull Request Review

1. Presentar los hallazgos al mantenedor: bloqueantes, no bloqueantes, riesgos residuales.
2. Usar `vscode_askQuestions`: "¿Cómo proceder tras el Execution Review?" con opciones [Abrir PR / Arreglar hallazgos bloqueantes / Cancelar].
3. **No avanzar a PR Review ni cerrar el ciclo hasta recibir una decisión explícita.**

### Paso 4 — Pull Request Review

Ejecutar `.stpr/review/pull-request-review.md`.

1. Revisar el diff del PR contra:
   - `.stpr/template/`
   - `.stpr/template/STPR_INVARIANTS.md`
   - `.stpr/review/CHECKLIST_REVISION.md`
   - Los artifacts de plan cuando existan
2. Priorizar: bugs, regresiones, contract drift, missing verification, <prioridades propias: migración legacy, gaps de documentación...>
3. Distinguir entre: hallazgos bloqueantes, no bloqueantes, riesgos residuales
4. Citar archivos y líneas concretas del PR
5. Output siguiendo la plantilla de `.stpr/review/pull-request-review.md`

## Arguments

- `/stpr` — detecta automáticamente la fase del ciclo basándose en el estado del repositorio y artifacts STPR
- `/stpr plan` — fuerza la fase de Plan (ruta guiada)
- `/stpr plan direct` — fuerza la fase de Plan (ruta directa)
- `/stpr implement` — fuerza la fase de Implementación (deben existir plan y tasks)
- `/stpr review` — fuerza la fase de Execution Review
- `/stpr pr` — fuerza la fase de Pull Request Review

Si el usuario describe un cambio junto con el comando (p. ej. `/stpr <ejemplo de cambio>`), usar ese texto como descripción del cambio en la fase de Plan.

## Reglas

- Idioma de salida: <IDIOMA>.
- Si no existe la carpeta de work/changes, crear la estructura al generar el primer plan.
- Si hay múltiples change-slug, preguntar al usuario cuál continuar.
- No generar código antes de que el plan esté completo y confirmado.
- Si un stop case de `.stpr/template/STPR_INVARIANTS.md` se activa, parar y pedir clarificación.
- Respetar las gates de aprobación entre fases con `vscode_askQuestions`.
- Si la verificación falla, el trabajo no está completo: fixar o registrar el gap bloqueante explícitamente.
