# Microlección 3: Formato para humanos

**Tiempo estimado:** 3–5 minutos

## Idea central

`Format-Table` favorece comparación horizontal; `Format-List` detalle vertical;
`Format-Wide` identificación compacta. El ancho del host puede truncar.

## Libreto para microvideo

Presenta diez columnas en una terminal estrecha. Selecciona solo las necesarias,
compara tabla y lista, y explica `-AutoSize` y `-Wrap` con sus costos. Menciona vistas
predeterminadas y `Format.ps1xml` sin convertirlo aún en objetivo de autoría. Usa
`Out-File` solo cuando el consumidor necesita texto. Cierra: una vista responde una
pregunta humana, no define el dato maestro.

## Comprobación rápida

¿Cuándo usar lista? Para pocos objetos con muchas propiedades o valores largos.
