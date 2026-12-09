# Template Reference Map

Este archivo es el entrypoint para usar `.stpr/template/` con mínimo contexto.

Usarlo junto con:

- `STPR_INVARIANTS.md`
- las referencias canónicas listadas abajo

## Goal

Usar este archivo para elegir la referencia canónica correcta rápidamente. El objetivo no es cargar todo el template, sino abrir el conjunto mínimo de archivos útil para la tarea.

Orden de lectura por defecto:

1. clasificar el módulo
2. elegir la referencia canónica
3. abrir solo el conjunto mínimo
4. abrir archivos opcionales solo si la tarea los necesita

## Template origin: <living repo modules | árbol paralelo .stpr/template/src/>>

En este repositorio, el template está **<backed by referencias vivas del repo | en un árbol paralelo>**.

Regla:

- Usar la referencia canónica listada abajo como referencia de implementación para código nuevo.
- No inventar patrones nuevos cuando una referencia ya muestra el patrón.
- <REGLA_MIGRACION: p. ej. no crear código nuevo en zonas legacy; aplicar touch-and-migrate — si aplica>

## Module layout (canónico para toda feature)

Toda feature bajo <RUTA_FEATURES> sigue este layout:

```
<RUTA_FEATURES>/<Feature>/
├── <ESTRUCTURA_CANONICA: layout de carpetas típico del stack>
```

El código compartido cross-cutting vive bajo <RUTA_SHARED>, NO bajo una feature concreta.

## Canonical Module Classification

<MATRIZ_CLASIFICACION: clasificar cada módulo afectado antes de generar. Tabla módulo → tipo/patrón → template-backed o skeleton-backed>

## Canonical References

| Nombre | Ruta | Patrón | Representa |
|---|---|---|---|
| <nombre> | <ruta> | <patrón> | <capability tipo: feature simple / feature con estado / integración externa / navegación...> |

## Testing References

| Nombre | Ruta | Patrón |
|---|---|---|
| <test canónico> | <ruta> | <patrón de test + fake> |

<DOCS_EXTRAS: referencias a documentos adicionales del template, p. ej. VIEWMODEL_TEST.md>

## Default reading order por tipo de tarea

- Feature nueva con UI/pantalla: <referencia> + <referencia navegación>
- Cambio en feature existente: abrir solo los archivos del módulo afectado + la referencia más cercana
- Integración externa: <referencia integración>
- Tests: <referencia testing> + fakes
