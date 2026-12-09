# Technical Debt Registry

Registro activo de deuda técnica y decisiones descartadas del proyecto **<NOMBRE_PROYECTO>**.

- El `Plan` debe consultar este registro antes de definir el alcance de un cambio.
- El `Review` verifica que ningún cambio empeora una entrada activa.
- Todo lo que una proposal declara out of scope debe acabar aquí o en otro slice.

## Entry format

```markdown
### TD-<n>: <título>

- **Added**: <fecha o cambio que la introdujo>
- **Context**: <por qué existe esta deuda>
- **Unblocker**: <qué necesita ocurrir para poder pagarla>
- **Next action**: <siguiente paso concreto>
- **Status**: active | paid
```

## Active

### TD-1: <ejemplo — reemplazar al montar el registro>

- **Added**: <cambio/fecha>
- **Context**: <...>
- **Unblocker**: <...>
- **Next action**: <...>
- **Status**: active

## Paid / History

<mover aquí las entradas pagadas con la fecha y el cambio que las resolvió>
