# Module Proposal Template

Usar este archivo para definir el `Plan` de un módulo/pantalla/feature completamente nueva en el proyecto **<NOMBRE_PROYECTO>**.

Es la ruta directa de planificación STPR para creación nueva (frente a `proposal-change-template.md`, que es para cambios en módulos existentes).

Antes de rellenarlo:

- leer `.stpr/template/README.md` para elegir la referencia canónica
- leer `.stpr/template/STPR_INVARIANTS.md` para confirmar boundaries y reglas de modelado
- consultar `.stpr/TECH_DEBT.md` (si existe) por deudas que afecten a la zona

## Module

<Nombre del módulo/pantalla nueva>

## Objective

<Qué problema resuelve este módulo y por qué importa ahora>

## Architecture Type

- <Patrón elegido: <patrones del proyecto>>
- <Justificación si no se elige el patrón por defecto>
- <Si es híbrido/migración parcial: qué parte usa cada patrón>

## Scope

- <Capability 1>
- <Capability 2>

## Capability Classification

- <Capability> -> <capa/componente> -> <referencia canónica>

## Mapping To Canonical Template

- <Capability> -> <ruta de referencia canónica> -> <por qué>

## Data Model

- <Entidades y value objects nuevos>
- <Identificadores: client-supplied o system-generated, mutables o inmutables>
- <Reglas de persistencia si aplica>

## Inputs And Outputs

- <Entradas: navegación, parámetros, deeplinks...>
- <Salidas: UI/estado/comportamiento observable>

## Business Rules

- <Regla 1>
- <Regla 2>

## State And Mutability

- <Estado del módulo y quién lo muta>
- <Read-only vs mutaciones de storage/sesión/remoto>

## Navigation

- <Puntos de entrada al módulo>
- <Flujos de salida del módulo>
- <Reglas de navegación del proyecto que aplican>

## Branch Strategy

- <Continuar rama actual o crear nueva; cambios de rama requieren confirmación>

## External Dependencies

- <Endpoints / servicios externos>
- <Frameworks y dependencias nuevas (requieren justificación si no están en el skeleton)>

## Error Model

- <Errores de dominio nuevos>
- <Mapeo de errores externos a dominio>
- <Presentación de errores al usuario>

## Documentation Impact

- <Docs / strings / release notes>

## Implementation Discipline

- Definir el primer vertical slice antes de empezar.
- Tests de comportamiento observable antes o junto a la implementación para capabilities no triviales.
- Código mínimo por slice, verificación por slice.
- No implementar un MVP amplio en una sola pasada.

## Minimum Verification

- [ ] <build>
- [ ] <tests del módulo>
- [ ] <lint>
- [ ] <docs/strings>

## Out Of Scope

- <Qué NO incluye>
- <Registrar diferidos en `.stpr/TECH_DEBT.md`>

## Notes

- <Clarificaciones opcionales y desviaciones permitidas>
