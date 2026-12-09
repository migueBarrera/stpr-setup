# Manual Review Checklist

Usar este checklist durante la fase de Review, tras la implementación y ejecución de tests, para verificar que el código generado se mantiene alineado con STPR y el template.

Este checklist es una guía de revisión humana. La IA puede ayudar a inspeccionar el codebase, comparar archivos y resumir hallazgos, pero la validación final es manual.

**Referencia:** Comparar contra **`.stpr/template/`** como fuente de verdad <Y_SKILLS: y contra las skills de calidad del proyecto si existen>.

---

## Plan Alignment

- [ ] `.stpr/TECH_DEBT.md` fue consultado durante la planificación y las deudas afectadas están citadas en la proposal (si el registro existe).
- [ ] El cambio no empeora ninguna deuda activa; las deudas resueltas se movieron al historial del registro.
- [ ] Todo lo declarado out of scope está registrado (en otro slice o en el registro de deuda) — nada queda fuera sin traza.
- [ ] El scope implementado coincide con la proposal aprobada.
- [ ] Los items out-of-scope no se implementaron por accidente.
- [ ] Cualquier desviación de diseño está documentada y justificada.
- [ ] La clasificación de la feature o capability es explícita y sigue siendo precisa.
- [ ] El patrón/tipo elegido es consistente con el plan.

## Execution Discipline

- [ ] El trabajo no trivial se implementó en vertical slices revisables.
- [ ] Cada slice completado incluye el contrato de la capability, implementación y verificación.
- [ ] Cada slice completó su verificación automática requerida antes de empezar el siguiente, o el gap bloqueante quedó registrado explícitamente.
- [ ] La lógica de dominio, parsing, filtering, matching y contratos nuevos están test-first o test-anchored donde sea práctico.
- [ ] La implementación no añadió múltiples capabilities no relacionadas o un MVP amplio en una sola pasada.
- [ ] El progreso entre slices solo se bloqueó por checks fallidos o ambigüedad real, no por pausas de confirmación innecesarias.

## Structure

- [ ] El módulo sigue la estructura canónica del tipo elegido: <ESTRUCTURA_CANONICA: layout esperado del módulo según patrón>.
- [ ] <Check de estructura 1: p. ej. repositorios viven en X con su interfaz en Y>.
- [ ] <Check de estructura 2: p. ej. código compartido solo en carpeta shared cuando es cross-cutting>.
- [ ] Los tests viven en <RUTA_TESTS> reflejando la estructura.
- [ ] Los fakes reutilizables viven en <RUTA_FAKES>.
- [ ] No se introdujeron módulos de producto específicos sin necesidad explícita.

## Architecture And <Migration | Legacy> Boundaries

- [ ] El flujo respeta: <FLUJO_CAPAS>.
- [ ] No hay lógica de negocio en <CAPAS_PROHIBIDAS>.
- [ ] <BOUNDARY_RULES: qué capa no importa qué, navegación, contratos...>.
- [ ] <MIGRACION_CHECKS: si hay política de migración — evaluación obligatoria, prioridad, deuda registrada, forbiddens... (copiar el bloque del stack de origen si aplica)>
- [ ] No se duplicaron conceptos: antes de crear entidades/servicios/policies nuevas se buscó un equivalente existente.
- [ ] No se usaron mocking frameworks cuando un fake era posible (o convención equivalente del stack).
- [ ] **Sin comentarios generados por IA**: el código no tiene comentarios explicativos añadidos por la IA, ni <MARCADORES_DEL_STACK: `// TODO`, `// FIXME`, `# ...` según lenguaje>. Si una porción necesitaba un comentario para entenderse, se refactorizó antes.
- [ ] **SOLID + Clean Code**: tipos y métodos pequeños con responsabilidad única, sin duplicación ni efectos ocultos, nombres claros.

## UI Contract

<UI_CONTRACT_CHECKS: solo si el proyecto tiene UI — screenshots, componentes de design system, validación estructural vs de dominio, strings localizados...>

## Tests

- [ ] Las reglas de dominio tienen unit tests donde aplica.
- [ ] El comportamiento visible de UI/API está cubierto por tests de la capa correspondiente.
- [ ] <TIPO_TEST_CHECKS: checks específicos de tests del stack — builders, fakes, naming...>.
- [ ] Tests de <tests de mutación de estado/efectos> cuando aplique: verificar que la mutación corresponde a una regla de negocio explícita, no a un side effect accidental.
- [ ] La verificación listada en el plan fue ejecutada.
- [ ] Los tests no dependen de estado oculto de la máquina local.

## Documentation

- [ ] <DOCS_CHECKS: strings/release notes/readme del proyecto según stack...>

## Stop Signal

Si cualquier item bloqueante no se cumple, la revisión NO se aprueba y se registra el hallazgo con el artifact fuente que debería haberlo prevenido.
