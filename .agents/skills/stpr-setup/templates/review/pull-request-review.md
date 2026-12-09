# Pull Request Review Prompt

Usar este prompt después de que se haya abierto un pull request.

## Objetivo

Revisar el pull request para merge readiness.
Enfocarse en problemas reales del cambio propuesto, no en reimplementarlo.

## Instrucciones

1. Revisar el diff del pull request contra:
   - `.stpr/template/`
   - `.stpr/template/STPR_INVARIANTS.md`
   - `.stpr/review/CHECKLIST_REVISION.md`
   - <SKILLS_DE_CALIDAD: skills del proyecto>
   - las proposals de plan relevantes cuando existan

2. Priorizar:
   - bugs
   - regresiones de comportamiento
   - contract drift (<CONTRATOS: protocolos, eventos de estado, navegación, paths de API según stack>)
   - verificación faltante o incorrecta
   - gaps de documentación (<DOCS: strings, release notes...>)
   - <PRIORIDADES_EXTRA: código legacy nuevo sin evaluación de migración, violaciones de boundaries...>

3. No sugerir reescrituras especulativas cuando la implementación actual es correcta.

4. Reportar solo issues que siguen existiendo en el pull request tal como fue abierto.
   - No discutir estados intermedios ya resueltos.
   - No inventar preocupaciones para hacer la revisión parecer exhaustiva.

5. Distinguir claramente entre:
   - hallazgos bloqueantes
   - hallazgos no bloqueantes
   - riesgos residuales

6. Cuando sea posible, citar archivos y líneas concretos del pull request.

## Expected Output

## Blocking Findings

- Hallazgos que deberían bloquear el merge
- Ordenados por severidad
- Preferir referencias de archivo y línea

## Non-Blocking Findings

- Issues menores, items de polish o follow-ups que no bloquean el merge

## Checklist Gaps

- Items del checklist `.stpr/review/CHECKLIST_REVISION.md` que no se cumplen en el PR

## Template Or Invariant Deviations

- Desviaciones de `.stpr/template/` o `.stpr/template/STPR_INVARIANTS.md` que siguen existiendo en el PR

## Residual Risks

- Riesgos reales restantes tras el merge, si los hay

## Merge Recommendation

- `ready`
- `ready with non-blocking follow-ups`
- `needs changes`
