# Execution Review Prompt

Usar este prompt tras la implementación y verificación, pero antes de abrir un pull request.

## Objetivo

Auditar el estado actual del repositorio y los artifacts de control STPR que lo moldearon.
Este paso no es para terminar código. Es para evaluar si el sistema STPR actual previno ambigüedad, drift y errores repetidos.

## Instrucciones

1. Auditar el estado actual del repositorio contra:
   - `.stpr/template/`
   - `.stpr/template/STPR_INVARIANTS.md`
   - <SKILLS_RECALIDAD: skills de calidad del proyecto>
   - las proposals de plan relevantes cuando existan

2. Verificar el resultado usando:
   - `.stpr/review/CHECKLIST_REVISION.md`

3. No fixar el proyecto directamente en este paso salvo que se pida explícitamente.

4. Evaluar solo el estado actual del repositorio.
   - No describir errores históricos, estados intermedios o issues ya resueltos.
   - No usar frases como `inicialmente`, `antes`, `durante la implementación`, `previamente` o equivalentes.
   - Si algo es correcto en el estado actual, no reportarlo como problema.

5. Si se encuentran desviaciones, drift, errores repetidos o ambigüedad evitable:
   - identificar si el problema pertenece al template, invariantes, artifacts de plan, prompts o artifacts de review
   - explicar qué artifact fuente debería haber prevenido el issue
   - proponer mejoras concretas en esos artifacts para ejecuciones futuras
   - centrarse en mejorar el sistema que produjo el resultado, no solo el resultado

6. <MIGRACION_REVIEW: si hay política de migración legacy — verificar si el cambio creó código legacy nuevo sin evaluar la migración, o tocó módulos legacy sin considerar migración. Si lo hizo, es un issue: el plan debería haber evaluado la migración. Mantener el patrón antiguo sin justificación explícita es un issue bloqueante.>

7. Al revisar archivos generados:
   - reportar solo issues reales y verificables que existen ahora
   - distinguir entre un problema actual real y una desviación menor de paridad/estilo
   - si una preocupación ya no existe, omitirla

## Expected Output

## Current Issues

- Hallazgos ordenados por severidad
- Solo incluir issues reales actuales
- Preferir referencias archivo por archivo cuando sea posible

## Minor Deviations

- Incluir issues de paridad, estilo, trazabilidad o cobertura que no rompen actualmente el resultado aprobado

## Template Or Invariant Deviations

- Listar solo desviaciones que siguen existiendo en el estado actual del repositorio

## Unsatisfied Checklist Items

- Incluir solo items del checklist que no se cumplen ahora

## Source Artifact To Improve

- Para cada issue importante, nombrar el artifact que debería mejorar:
  - template
  - invariantes
  - artifacts de plan
  - prompts
  - artifacts de review

## Improvement Proposals

- Cambios concretos a los artifacts STPR que prevenirían el issue en ejecuciones futuras

## Residual Risks

- Solo riesgos residuales actuales

## <Migration | Legacy> Evaluation

- Estado de la evaluación de migración si el cambio tocó zonas legacy
