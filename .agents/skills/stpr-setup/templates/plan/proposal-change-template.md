# Change Proposal Template

Usar este archivo para definir el `Plan` de un cambio en un módulo o feature ya existente en el proyecto **<NOMBRE_PROYECTO>**.

Es la ruta directa de planificación STPR:

- defines el plan del cambio explícitamente
- la IA trabaja desde un plan más tight con menos interpretación

La proposal debe ser compacta y functional-first.
Mantener detalle técnico solo cuando cambia arquitectura, contratos, mutabilidad, boundaries de validación o estrategia de tests.
No pre-decidir tipos o carpetas de implementación concretas salvo que esa decisión de modelado sea parte del contrato del cambio.

Antes de rellenarlo:

- leer `.stpr/template/README.md` para elegir la referencia canónica de cada capability afectada
- leer `.stpr/template/STPR_INVARIANTS.md` para confirmar boundaries y reglas de modelado
- consultar `.stpr/TECH_DEBT.md` (si existe) por deudas activas en las zonas tocadas

## Change

<Nombre corto o descripción de una línea del cambio>

## Objective

<Qué problema resuelve este cambio y por qué importa ahora>

## Affected Module

- <Ruta del módulo: `<ruta canónica del módulo>`>
- <Tipo/patrón del módulo: <patrones del proyecto>>
- <Si es legacy: evaluar migración en este cambio — ver la sección de Migration Evaluation si aplica>

## Scope

- <Capability nueva o modificada 1>
- <Capability nueva o modificada 2>

## Capability Classification

- <Capability afectada> -> <capa/componente según arquitectura del proyecto> -> <referencia canónica en `.stpr/template/README.md`>

Clasificar las capabilities afectadas a nivel de comportamiento o boundary arquitectónico. Preferir entradas como "validación de input -> <capa>" o "acceso a red -> <capa>" antes que decisiones de implementación concretas.

## Mapping To Canonical Template

- <Capability afectada> -> <ruta de referencia canónica> -> <por qué es la referencia más cercana>

Referencias canónicas disponibles (ver `.stpr/template/README.md`):

<LISTA_REFERENCIAS>

## Inputs And Outputs

- <Argumentos/inputs de navegación o entrada afectados>
- <Output o comportamiento de UI/API afectado>

## Business Rules

- <Regla 1>
- <Regla 2>

## State And Mutability

- <Qué estado cambia por este cambio>
- <Si el cambio es read-only o muta archivos, procesos, sesión, storage local o recursos remotos>

## Branch Strategy

- <Continuar en la rama actual o crear una nueva; los cambios de rama requieren confirmación del mantenedor>

## External Dependencies

- <Endpoints / APIs externas afectados>
- <Claves de settings/sesión/storage afectadas>
- <Frameworks afectados>

## Error Model

- <Errores esperados introducidos o cambiados>
- <Cómo se mapean los errores externos a errores de dominio>
- <Cómo se muestran los errores al usuario>

## Documentation Impact

- <Docs / strings / release notes afectados>
- <Si no hace falta update de documentación, explicar por qué>

## Implementation Discipline

- Definir el primer vertical slice antes de empezar la implementación.
- Para cada capability no trivial, escribir o actualizar tests de comportamiento observable y lógica de dominio antes o junto a la implementación.
- Implementar solo el código mínimo requerido para el slice actual antes de pasar al siguiente.
- Ejecutar la verificación requerida del slice actual antes de empezar el siguiente, o registrar el gap de verificación explícitamente.
- No implementar múltiples capabilities no relacionadas o un MVP amplio en una sola pasada cuando el trabajo pueda dividirse en tareas de nivel capability.

## Minimum Verification

- [ ] <VERIFICACION_1: comando de build>
- [ ] <VERIFICACION_2: tests del módulo afectado>
- [ ] <VERIFICACION_3: lint>
- [ ] <VERIFICACION_4: docs/strings si aplica>

## <Migration Evaluation | Legacy Touch Policy> (If Applicable)

- ¿Es el módulo afectado legacy del patrón antiguo? [ ] Sí [ ] No
- Si sí, ¿es viable migrar al patrón objetivo en este cambio? [ ] Sí, migrar [ ] No, justificar bloqueo:
  - <Bloqueo que impide la migración>
- Si la migración es parcial, ¿qué se migra y qué queda como está?
  - <Parte migrada>
  - <Parte que permanece — registrar como deuda técnica en `.stpr/TECH_DEBT.md`>
- ¿Se añade código nuevo al patrón antiguo en un módulo que debería migrarse? Si sí, justificar por qué.

## Out Of Scope

- <Qué NO incluye este cambio>
- <Verificación de deuda: todo item diferido pensado para retomarse después debe añadirse a `.stpr/TECH_DEBT.md` con su entrada correspondiente>

## Notes

- <Clarificaciones de implementación opcionales>
- <Resumir terminología de dominio o invariantes solo si afectan materialmente a este cambio>
- <Documentar cualquier desviación permitida de la referencia de template mapeada; si no hay, declarar que no se permiten desviaciones>
