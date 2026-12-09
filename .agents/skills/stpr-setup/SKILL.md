---
name: stpr-setup
description: 'Monta la infraestructura STPR (Skeleton-Template-Plan-Review) completa en un proyecto nuevo o existente. Use when se pide instalar, montar, portar o configurar STPR en un repositorio: crea la carpeta .stpr/, los artefactos de plan, review, invariantes y el prompt /stpr, adaptados al stack del proyecto tras un discovery guiado.'
category: workflow
version: 1.1.0
---

# Skill: Montar STPR en un proyecto

## Propósito

Instalar la infraestructura del método **STPR** (Skeleton-Template-Plan-Review)
en cualquier proyecto. La skill **pregunta todo lo necesario** mediante un
discovery guiado (cada pregunta incluye un ejemplo de respuesta esperada) y
luego **genera y personaliza** toda la estructura a partir de las plantillas
de la carpeta `templates/` de esta skill.

Principio central del método: el humano decide, la IA ejecuta, la
verificación y la revisión validan. STPR usa la IA para replicar patrones
validados, no para inventar arquitectura desde cero.

## Cuándo usar

- "Monta/instala/configura STPR en <proyecto>"
- "Porta STPR a un nuevo stack/proyecto"
- "Crea la infraestructura de /stpr para X"
- Auditar y completar una instalación STPR parcial

## Principios de portabilidad (leer siempre antes de generar)

Lo portable de STPR **no es la estructura de otro proyecto, es el sistema**.
Cada pieza tiene un papel; al montar STPR en un proyecto nuevo hay que
identificar qué cumple ese papel en el proyecto destino:

| Pieza | Papel | Qué NO copiar |
|---|---|---|
| Skeleton | La base técnica estable que la IA no debe reinventar (estructura, dependencias, comandos de build/test) | La estructura de carpetas exacta de otro stack |
| Template | Ejemplos de código REALES del propio repo destino + invariantes | Referencias que no existan en el repo destino |
| Invariants | Líneas rojas no negociables, en 4 niveles (ver `templates/STPR_INVARIANTS.md`) | Reglas de stack que el proyecto no usa |
| Plan | Cerrar las decisiones importantes ANTES de generar código. Puede ser un prompt guiado, un proposal template, OpenSpec, SpecKit, issues, RFCs... | Un mecanismo concreto de otro flujo |
| Review | Validar que el resultado sigue plan, template e invariantes | Checklists de otras capas de validación ajenas al proyecto |

Los 4 niveles de invariantes (la regla al adaptar es traducir la intención,
no copiar el texto literal):

1. **Generales de STPR** (portables, casi universales): plan escrito previo;
   la IA no valida el resultado; si no se ejecuta la verificación requerida
   el trabajo no está terminado; si una desviación se repite se mejora el
   skeleton, template, invariantes, plan o checklist.
2. **De arquitectura**: dependen de la arquitectura real del proyecto
   (Clean Architecture, hexagonal, event-driven, CQRS, frontend por
   features, mobile por feature...): boundaries de capas, dónde vive la
   lógica de negocio, qué no puede importar qué, contratos públicos.
3. **De testing y verificación**: qué capa cubre qué (dominio, integración,
   contratos públicos) y qué verificación mínima hace "terminado" un cambio.
4. **De stack y proyecto**: las menos portables (frameworks concretos, DI,
   storage seguro, routing, naming, límites de estilo, frameworks
   prohibidos sin plan aprobado).

Adaptación por contexto (qué suelen cubrir las invariantes de cada tipo):

- **Backend**: capas, persistencia, contratos HTTP, validaciones,
  auth/seguridad, semillas de datos, migraciones.
- **Frontend**: límites entre features, dónde vive el estado, cómo se llaman
  las APIs, design system, testing de flujos de usuario sin sobretestear
  componentes simples.
- **Mobile**: separación presentation/domain/data, DI, cliente de red,
  almacenamiento local seguro, navegación controlada, UI state explícito,
  ViewModel/presenter sin conocer implementaciones concretas de red.
- **Legacy**: el proyecto existente puede ser Skeleton, pero NO todo el
  proyecto es Template: el template debe salir de una parte saneada o una
  feature nueva bien implementada. Preguntar: ¿qué partes NO quiero que la IA
  copie? ¿qué patrón SÍ quiero repetir? ¿qué reglas impiden que la IA replique
  la arquitectura antigua? Si existe una zona prohibida para código nuevo,
  declarar la política de migración (p. ej. touch-and-migrate): todo cambio
  que toque la zona legacy debe declararlo en el plan y el review la verifica.

Regla de oro: si una desviación se repite, se mejora el skeleton, template,
invariantes, plan o checklist — no solo el código generado.

## Procedimiento

### Fase 0 — Localizar y auditar el proyecto destino

1. Confirmar la ruta absoluta del repositorio destino.
2. Auditar el estado actual:
   - ¿Existe ya `.stpr/`? ¿Existe `.github/prompts/stpr*`? Si hay instalación
     previa, no sobrescribir: proponer completar/actualizar y pedir confirmación.
   - ¿Existe `.github/copilot-instructions.md`? ¿`.github/skills/`? ¿agentes?
     ¿`AGENTS.md` en la raíz?
   - Detectar stack, gestor de dependencias y estructura de carpetas real.
3. Si el proyecto está vacío o es greenfield, avisar: STPR asume un skeleton
   estable. En greenfield el propio repo recién creado actúa como skeleton y
   el template debe empezar con las primeras 1-2 features bien hechas como
   referencias canónicas. Un mal template amplifica deuda técnica.

### Fase 1 — Discovery obligatorio (preguntar, no asumir)

Haz TODAS estas preguntas con opciones acotadas cuando exista (usa `ask_user` /
`vscode_askQuestions`), agrupándolas en tandas de 3-4 máximo. Cada pregunta
incluye un **ejemplo de respuesta** para que el usuario calibren su propia
respuesta; si la pregunta ya trae opciones, preséntalas tal cual y cita el
ejemplo solo cuando la opción elegida lo requiera. Si tras 2 tandas la
respuesta sigue vaga, proposa tú un valor por defecto razonable y pídele que
confirme o corrija en una sola pregunta (no insistir pregunta a pregunta sin
progresar).

**Identidad del proyecto**

1. Nombre corto del proyecto y descripción de una línea (para cabeceras).
   - Ejemplo: `GestiónPedidos — API de gestión de pedidos del almacén`
2. Plataforma/stack: backend / Android / iOS / frontend web / CLI / otro.
   - Ejemplo: `Android`.
3. Lenguaje y frameworks principales (los que la IA no debe reinventar).
   - Ejemplo: `Kotlin, Clean Architecture, Dagger, Retrofit, Jetpack Compose`.
4. Idioma de salida de los artifacts STPR: español o inglés.
   - Ejemplo: `español`.

**Skeleton**

5. ¿Proyecto existente (el repo actúa como skeleton) o base nueva?
   - Ejemplo: `Existente, evolucionando desde hace 2 años`.
6. Rutas clave del skeleton: raíz de código, carpeta de features/módulos,
   carpeta de tests, carpeta de fakes si existe, carpeta de código
   compartido. Verificar que EXISTEN en disco antes de escribirlas.
   - Ejemplo: `features en app/src/main/java/com/acme/feature/, tests en
     app/src/test/java/com/acme/, fakes en app/src/test/fakes/`.
7. Scripts/comandos de verificación obligatorios: build, test unitarios,
   test e2e/integración, lint. Pedir el comando EXACTO tal como se ejecuta.
   - Ejemplo: `build: ./gradlew :app:assembleDebug, unit tests:
     ./gradlew :app:testDebugUnitTest, lint: ./gradlew lintDebug`.

**Template**

8. ¿Referencias canónicas vivas (features reales del repo — recomendado) o
   árbol paralelo `.stpr/template/src/`?
   - Ejemplo: `Vivas: las features están bajo feature/ y son suficientes como
     espejo`.
9. Enumerar referencias canónicas: para cada una, nombre, ruta exacta
   (verificada en disco), patrón que representa y qué capability tipo
   representa. Mínimo 1; recomendado 2-4 (una simple, una con estado
   mutable/integración externa, y una de test si hay test canónicos).
   - Ejemplo: `1) feature/orders/ — feature simple con estado: lista +
     ViewModel + use case + repository; 2) feature/payments/ — integración
     externa con callbacks y manejo de errores; 3) test: OrdersViewModelTest.kt
     con fake de repository`.
10. ¿Referencias de testing? (test de la capa observable + fakes canónicos.)
    - Ejemplo: `ViewModels probados con runTest + fakes; FakeOrderRepository
      en test/fakes/`.
11. ¿Documentos template adicionales? (p. ej. documento de patrones de test
    del stack, de navegación, de manejo de errores...)
    - Ejemplo: `Sí: un VIEWMODEL_TEST.md con el patrón builder que queremos
      que todo el equipo replique`. (O `No`.)

**Invariantes**

12. Arquitectura y flujo de capas. ¿Qué capa no puede importar qué?
    ¿Dónde vive la lógica de negocio?
    - Ejemplo: `presentation → domain → data; domain/ no importa data/; la
      lógica de negocio vive en use cases de domain/`.
13. ¿Política de migración legacy? (p. ej. una zona legacy donde no se
    escribe código nuevo — touch-and-migrate — o una migración tecnológica
    progresiva, como UIKit → SwiftUI). Si existe, es bloqueante en plan y
    review.
    - Ejemplo: `Sí: el código bajo src/legacy/ está prohibido para código
      nuevo; tocarlo obliga a migrarlo en el mismo cambio`. (O `No`.)
14. Reglas de stack no negociables: DI, almacenamiento seguro, navegación,
    naming, límites de línea, prohibición de comentarios de IA, fakes sobre
    mocks, frameworks prohibidos...
    - Ejemplo: `inyección solo vía Dagger; tokens en EncryptedSharedPreferences;
      sin frameworks mocking (fakes sobre mocks); líneas de 120; sin
      comentarios generados por la IA; sin Coil/Glide sin plan aprobado`.
15. Stop cases: situaciones donde la IA debe parar y pedir clarificación.
    - Ejemplo: `añadir una nueva dependencia/framework; cambiar contratos de
      API expuestos; borrar un símbolo público; tocar zonas de seguridad`.

**Plan**

16. Ubicación de artifacts de plan:
    `.stpr/work/changes/<change-slug>/` (recomendado) o
    `.stpr/plan/proposal-<slug>.md`.
    - Ejemplo: `.stpr/work/changes/<change-slug>/plan.md + tasks.md`.
17. Rutas de plan: ¿guiada (documento de discovery con prompts numerados),
    directa (proposal template) o ambas? (Recomendado: ambas.)
    - Ejemplo: `ambas: guiada cuando el cambio tiene ambigüedad, directa
      cuando ya está claro`.
18. ¿Template para módulos/pantallas nuevas además del de cambios?
    - Ejemplo: `Sí, porque creo features nuevas con frecuencia`. (O `No`.)
19. ¿Registro `TECH_DEBT.md` consultado por el plan y verificado por el
    review? (Recomendado: sí.)
    - Ejemplo: `Sí, ya tengo deuda pendiente y quiero que no se pierda`.
      (O `No`.)

**Review y control**

20. ¿Gates de aprobación manual entre fases (Plan→Impl, Impl→Review,
    Review→PR) con `vscode_askQuestions`? (Recomendado: sí.)
    - Ejemplo: `Sí`.
21. ¿`template-origin.yml` declarando las referencias canónicas como
    documento? (Recomendado: sí.)
    - Ejemplo: `Sí`.
22. Skills complementarias a referenciar en el prompt /stpr (sustainable-code,
    code-smells, unit-test...). Verificar que existen en el repo destino; si
    no existen, excluirlas (o proponer crearlas aparte, pero no ahora).
    - Ejemplo: `Referenciar sustainable-code y code-smells-clean-architecture;
      unit-test no existe en este repo`. (O `ninguna`.)

Si una respuesta entra en conflicto con lo que existe en disco (rutas que no
existen, comandos que no funcionan), detener y clarificar antes de generar.

### Fase 2 — Generar la estructura `.stpr/`

Copiar las plantillas de esta skill (`templates/`) al repo destino y
personalizarlas con las respuestas. Reglas:

1. Cada archivo se copia a su ruta destino y se rellenan solo los
   placeholders de **configuración** (ver reglas sobre placeholders abajo).
2. Adaptar siempre al stack siguiendo los Principios de portabilidad:
   lo portable es el sistema, no el stack. No copiar reglas de otro stack.
3. Estructura a generar (los (siempre) son siempre; el resto según
   discovery):

```
.stpr/
├── README.md                           (siempre)
├── TECH_DEBT.md                        si discovery=19 sí
├── template-origin.yml                 si discovery=21 sí
├── plan/
│   ├── proposal-change-template.md     (siempre, ruta directa)
│   ├── proposal-module-template.md     si discovery=18 sí
│   └── change.md                       si discovery=17 incluye guiada
├── template/
│   ├── README.md                       (siempre)
│   ├── STPR_INVARIANTS.md              (siempre)
│   └── <docs extra>                     si discovery=11 sí
└── review/
    ├── CHECKLIST_REVISION.md            (siempre)
    ├── execution-review.md             (siempre)
    └── pull-request-review.md          (siempre)
```

4. Personalizar `.stpr/README.md`, `STPR_INVARIANTS.md` y las plantillas de
   plan traduciendo cada sección al stack del proyecto: los 4 niveles de
   invariantes, las secciones de plan según el flujo de capas del discovery,
   los checks específicos según la arquitectura.
5. Crear `.stpr/work/changes/` (o la ubicación elegida) solo cuando se genere
   el primer plan; si ya existe, respetar su contenido.

### Fase 3 — Crear el prompt `/stpr`

Generar `.github/prompts/stpr.prompt.md` (o `stpr.md` si el usuario lo pide)
a partir de `templates/stpr.prompt.md` con:

- Frontmatter `description` en el idioma elegido.
- Contexto del proyecto (stack, arquitectura, política de migración si hay).
- Las fuentes de verdad (`+ skills complementarias`).
- Paso 0 (detección de fase), Paso 1 Plan (rutas guiada/directa según
  discovery), Paso 2 Implementación (reglas del stack + verificaciones
  EXACTAS de los comandos del discovery), Paso 3 Execution Review, Paso 4 PR
  Review.
- Argumentos: `/stpr`, `/stpr plan`, `/stpr plan direct`, `/stpr implement`,
  `/stpr review`, `/stpr pr`.
- Sección de gates si discovery=20 sí.
- Reglas finales: idioma, stop cases, no generar código antes del plan, no
  crear/cambiar ramas sin confirmación.

Si el repo destino no tiene `.github/copilot-instructions.md`, preguntar si
se quiere crear uno mínimo; no generarlo sin permiso.

### Fase 4 — Validación

1. Verificar que TODAS las rutas citadas en los artifacts generados existen
   en disco (referencias canónicas, skeleton, tests, skills).
2. Verificar que los comandos de verificación citados son ejecutables (no
   ejecutarlos; el usuario los validó en el discovery).
3. Chequeo de consistencia: nombres de rutas de plan idénticas entre
   README.md, stpr.prompt.md y las plantillas; idioma homogéneo; invariante
   de migración presente en plan Y review si se declaró (pregunta 13).
4. Presentar el árbol generado y pedir al usuario que revise los puntos
   críticos: referencias canónicas, comandos de verificación y stop cases.

### Fase 5 — Entrega

Resumen final con:

- Árbol de archivos creados/modificados
- Las decisiones tomadas en el discovery (tabla compacta)
- Cómo usar `/stpr` (argumentos y ejemplo `/stpr plan <cambio>`)
- Qué queda abierto (p. ej. seguir mejorando invariantes tras las primeras
  ejecuciones; la regla de oro de los Principios de portabilidad)

## Reglas

- Nunca escribir en el repo destino sin haber completado el discovery.
- Nunca copiar una regla específica de otro stack sin adaptarla.
- Verificar en disco cada ruta citada antes de escribirla en un artifact.
- No sobrescribir artifacts existentes sin confirmación explícita.
- No ejecutar builds ni tests del proyecto destino desde esta skill.
- Distinguir dos tipos de placeholder al personalizar:
  - **Configuración** (descriptivos de rutas/comandos, p. ej.
    `<NOMBRE_PROYECTO>`, `<RUTA_FEATURES>`, `<COMANDOS>`): deben quedar
    RESUELTOS con las respuestas del discovery.
  - **Contenido del usuario** (p. ej. `<Rule 1>`, `<título>`,
    `<Regla 1>` dentro de las plantillas de proposal, checklist y registro
    de deuda): deben PERMANECER, porque los rellena quien escribirá cada
    plan. Nunca rellenarlos con suposiciones.
- Output de la skill en el idioma en el que hable el usuario.
