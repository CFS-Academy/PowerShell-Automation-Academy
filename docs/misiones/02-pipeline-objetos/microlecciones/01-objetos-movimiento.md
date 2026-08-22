# Microlección 1: Objetos en movimiento

**Tiempo estimado:** 3–5 minutos

## Idea central

El operador `|` envía resultados al siguiente comando como objetos identificables.
Cada etapa recibe, procesa y puede emitir objetos nuevos o modificados.

## Libreto para microvideo

Compara una tubería de texto con cajas etiquetadas que conservan tipo y propiedades.
Recorre `Get-Process | Get-Member` de izquierda a derecha. Explica que los objetos
normalmente llegan uno por uno y que la pantalla es el destino final, no el pipeline.
Muestra que una colección pasada por `-InputObject` puede recibirse como un único
array, distinto de canalizar sus elementos. Cierra siguiendo siempre el tipo.

## Comprobación rápida

¿Qué viaja entre `Get-Process` y `Get-Member`? Objetos de proceso, no las columnas
dibujadas en la consola.
