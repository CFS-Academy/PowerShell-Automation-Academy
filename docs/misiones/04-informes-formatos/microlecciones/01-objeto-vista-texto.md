# Microlección 1: Objeto, vista y texto

**Tiempo estimado:** 3–5 minutos

## Idea central

Un objeto conserva estructura; una vista decide qué mostrar; texto y archivos son
representaciones con pérdida o transformación potencial.

## Libreto para microvideo

Muestra el mismo proceso con `Get-Member`, `Format-Table` y `Out-String`. Explica que
las vistas predeterminadas ocultan propiedades sin eliminarlas. Tras `Format-*` viajan
objetos internos de formato; tras `Out-String`, texto. Dibuja una bifurcación:
objetos hacia exportación y objetos hacia pantalla. Cierra identificando el tipo en
cada frontera.

## Comprobación rápida

¿`Format-List *` descubre el contrato completo? Muestra más propiedades, pero
`Get-Member` sigue siendo la herramienta para tipo y miembros.
