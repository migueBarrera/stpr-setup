# STPR En Este Repositorio

Esta carpeta contiene los artifacts del método STPR adaptados al proyecto **<NOMBRE_PROYECTO>** (<STACK>).

STPR significa:

- `Skeleton`
- `Template`
- `Plan`
- `Review`

No es un prompt. No es una herramienta específica. No es OpenSpec.

Es una forma de controlar el desarrollo asistido por IA sin delegar arquitectura, planificación ni validación.

## Objetivo

Usar la IA para replicar patrones validados, no para inventar arquitectura desde cero.

**Objetivo del proyecto**: <OBJETIVO_PROYECTO: p. ej. migración progresiva de legacy a X, consolidar vertical slices...>

Principio central:

- el humano decide
- la IA ejecuta
- la verificación y la revisión validan

Regla de ejecución:

- para los vertical slices planificados, el modelo debe ejecutar las verificaciones requeridas
- si las verificaciones pasan, debe continuar automáticamente
- solo debe interrumpir al usuario cuando haya ambigüedad real o un fallo bloqueante

## Estructura

`template/`

- referencias canónicas de código (vivas en <RUTA_REFERENCIAS>)
- invariants técnicas del contrato técnico

`plan/`

- plantillas de planificación para cambios y módulos nuevos
- estructura directa con control manual

`review/`

- checklist de revisión reutilizable
- prompts de auditoría/revisión de ejecución y PR

`TECH_DEBT.md`

- registro activo de deuda técnica y decisiones descartadas
- el `Plan` debe consultarlo antes de definir alcance; el `Review` verifica que ninguna empeora

## Skeleton

El `skeleton` es la base técnica del proyecto:

- estructura de carpetas (<RUTAS_PRINCIPALES>)
- dependencias (<DEPENDENCIAS>)
- arquitectura (<ARQUITECTURA>)
- skills de Copilot (`.github/skills/` si aplica)
- scripts de build y test (<COMANDOS>)

En este proyecto, **el propio repositorio actúa como skeleton**.

## Template

El `template` es el contexto de mayor valor para la IA porque contiene estructuras de referencia concretas que el modelo puede replicar.

Ruta principal:

- `.stpr/template/README.md`

Contrato técnico:

- `.stpr/template/STPR_INVARIANTS.md`

Referencias canónicas en este repo:

<REFERENCIAS_CANONICAS: lista con nombre, ruta, patrón y qué representa cada una>

Usar `.stpr/template/README.md` para seleccionar la referencia más cercana antes de generar código.

## Plan

El `plan` es obligatorio antes de generar cambios no triviales.

Usar:

- `.stpr/plan/proposal-change-template.md` (para cambios en módulos existentes)
- <`.stpr/plan/proposal-module-template.md`> (para módulos/pantallas nuevos, si existe)

Artifacts de plan generados en:

- <UBICACION_PLAN: `.stpr/work/changes/<change-slug>/plan.md` + `tasks.md` o `.stpr/plan/proposal-<slug>.md`>

Cuándo usarlo:

- al crear un módulo o pantalla nueva
- al definir un cambio no trivial en un módulo existente
- al preparar artifacts de planificación antes de implementar

## Review

`Review` es la capa de control final.

Debe verificar:

- fidelidad al template
- respeto de las invariantes
- verificación relevante
- ausencia de desviaciones innecesarias

Recursos:

- `.stpr/review/CHECKLIST_REVISION.md`
- `.stpr/review/execution-review.md`
- `.stpr/review/pull-request-review.md`

## Skills Existentes

<SKILLS: skills de Copilot que complementan STPR, con sus rutas. STPR no las reemplaza: las orquesta en un sistema coherente>

## Golden Rule

Si una herramienta cambia, desaparece o se vuelve demasiado cara, tu forma de trabajar no debe romperse.

Por eso el núcleo del método vive en tus propios archivos:

- skeleton
- template
- plan
- review
