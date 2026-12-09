# STPR Invariants

Este archivo es el contrato técnico reutilizable para el proyecto **<NOMBRE_PROYECTO>** (<STACK>).

Usar este archivo solo para reglas no negociables. Las decisiones específicas de módulo pertenecen a la proposal del Plan correspondiente.

Los invariantes se organizan en 4 niveles (la regla al adaptar es traducir la intención, no copiar el texto literal):

1. invariantes generales de STPR (portables, casi universales)
2. invariantes de arquitectura (dependen de la arquitectura del proyecto: Clean Architecture, hexagonal, event-driven, CQRS, frontend por features, mobile por feature + DI...)
3. invariantes de testing y verificación (qué capa valida qué y qué suite hace un cambio "terminado")
4. invariantes de stack y proyecto (las menos portables: frameworks concretos, DI, storage, routing, naming...)

## 1. STPR Method Invariants

### Skeleton

- El proyecto debe tener una base técnica estable antes de pedir generación no trivial.
- El skeleton define la estructura mínima, el workflow y las verificaciones esperadas para iterar de forma consistente.
- En este proyecto, el propio repositorio actúa como skeleton operativo.

### Template

- El template debe guiar estructura, naming y boundaries sin forzar módulos de producto concretos.
- La generación no debe inventar arquitectura, naming o patrones cuando ya existe una regla de template aplicable.
- El template debe mantenerse genérico a nivel de patrón (<PATRONES: p. ej. VIPER/MVVM, vertical slice...>) salvo que un módulo concreto lo estreche.

### Plan

- El trabajo no trivial debe partir de un plan explícito capturado en archivos, no solo en el contexto del chat.
- Toda proposal debe consultar `.stpr/TECH_DEBT.md` (si existe el registro) y evaluar la deuda que afecta a los archivos/capabilities tocados.
- **Out of scope no es olvido**: todo lo que la proposal excluye explícitamente debe acabar implementado en otro slice o registrado en `.stpr/TECH_DEBT.md` con contexto, desbloqueante y siguiente acción.
- El plan debe definir alcance, out of scope, capabilities impactadas y verificación requerida.
- Toda feature o módulo planificado debe clasificarse antes de implementar.
- Los planes para cambios que afectan UI visible deben declarar impacto de navegación; si no requiere update, el plan debe decir por qué.
- Si los artifacts del plan entran en conflicto con estas invariantes o con el diseño aprobado, la planificación debe parar y clarificarse antes de generar código.

### Execution

- La ejecución debe implementar el plan aprobado sin expandir scope.
- La ejecución debe respetar la estructura seleccionada y las invariantes activas.
- La ejecución no debe crear ni cambiar ramas sin confirmación del mantenedor.
- La implementación no trivial debe avanzar en vertical slices pequeños que se puedan revisar y verificar independientemente.
- Un vertical slice debe incluir el contrato de la capability (<CONTRATO_SLICE: protocol + builder / interfaz + implementación según stack>), el código mínimo y la verificación requerida para ese slice.
- Para lógica de dominio, parsing, filtering, matching y contratos de UI, preferir tests antes o junto a la implementación.
- Antes de crear entidades, value objects, servicios, policies o builders nuevos, la ejecución debe buscar conceptos equivalentes existentes en el codebase y reutilizarlos o extenderlos en vez de duplicar. Si el mismo concepto lo necesita más de una feature, aplicar la regla de duplicación cross-feature o registrar por qué los conceptos son intencionalmente distintos.
- No implementar múltiples módulos no relacionados o un MVP amplio en una sola pasada cuando el plan aprobado puede dividirse en tareas de módulo o capability.
- Antes de pasar al siguiente slice, ejecutar la verificación requerida del slice actual.
- Si las verificaciones pasan, continuar al siguiente slice automáticamente sin pedir confirmación.
- Si las verificaciones fallan, fixar el fallo o registrar el gap bloqueante explícitamente antes de continuar.
- Interrumpir al usuario entre slices solo cuando haya ambigüedad real de alcance, diseño o comportamiento esperado.
- La ejecución está completa solo cuando el scope aprobado está implementado, la verificación requerida pasa y la revisión no encuentra issues bloqueantes sin resolver.

### Review

- La revisión debe checkear arquitectura, semántica de dominio, contrato de UI, cobertura relevante y alineación con el plan.
- La revisión debe validar sostenibilidad y fidelidad de boundaries, no solo comportamiento funcional.
- <PRIORIDAD_REVIEW: p. ej. hallazgos de migración legacy priorizados — si aplica>
- Las desviaciones recurrentes deben corregirse mejorando el skeleton, template, invariantes o prompts.

## 2. Architecture Invariants

<ARQUITECTURA:flujo de capas, boundaries, dónde vive la lógica de negocio, navegación, estructura canónica de módulo...>

Secciones típicas a adaptar (según la arquitectura del proyecto):

- ### Flujo y capas — el flujo de capas del proyecto (p. ej. View → ViewModel → DataManager → Server, o presentation → domain → data, o Application/Domain/Infrastructure)
- ### Layer Boundaries — qué capa no puede importar qué, dónde vive cada tipo de código, dónde vive la lógica de negocio
- ### <POLITICA_MIGRACION> (solo si hay política de migración del discovery) — p. ej. migración legacy → nuevo patrón: default para código nuevo, evaluación obligatoria al tocar legacy, criterios de viabilidad, migraciones incrementales con registro de deuda, forbiddens

Si el proyecto no usa ninguna de las arquitecturas típicas, derivar las invariantes de los Principios de portabilidad de `SKILL.md` (backend / frontend / mobile / legacy).

## 3. Testing Invariants

- La IA no valida el resultado final.
- Si no se ejecuta la verificación requerida, el trabajo no está terminado.
- Si cambia comportamiento observable, debe cambiar o añadirse cobertura.
- Los tests deben validar comportamiento, no detalles accidentales de implementación.
- <TESTING_STACK: qué capa cubre dominio, integración y contratos públicos; builders/fixtures; fakes sobre mocks; ubicación de fakes; suites obligatorias>

## 4. Stack And Project Invariants

<STACK_REGLAS: DI, rutas de registro, storage seguro, navegación, límites de estilo, prohibición de comentarios de IA, frameworks prohibidos sin plan aprobado, etc.>

## Stop Cases

La IA debe PARAR y pedir clarificación cuando:

<STOP_CASES: p. ej.>
- un task añade código en una zona prohibida por la política de migración
- una respuesta del discovery entra en conflicto con estas invariantes
- el plan deja ambiguo algo que afecta alcance, contrato, datos, validación o tests
- se necesita introducir un framework o dependencia alternativa sin plan aprobado
