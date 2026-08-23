# Microlección 3: Filtrar con intención

**Tiempo estimado:** 3–5 minutos

## Idea central

`Where-Object` conserva los objetos cuya condición resulte verdadera. `$_` representa
el objeto actual dentro del bloque.

## Libreto para microvideo

Parte de un inventario de procesos. Construye `Where-Object { $_.WorkingSet64 -gt 100MB }`.
Separa propiedad, operador y valor; explica `-eq`, `-ne`, `-gt`, `-like` y `-match`
sin confundirlos con asignación. Compara sintaxis de bloque y simplificada. Filtra lo
más cerca posible del origen cuando este tenga filtro propio. Cierra probando límites,
nulos y tipos, no solo el caso feliz.

## Comprobación rápida

¿Filtrar cambia las propiedades? No: decide qué objetos continúan.
