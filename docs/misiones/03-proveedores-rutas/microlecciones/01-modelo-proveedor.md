# Microlección 1: Una interfaz para muchos almacenes

**Tiempo estimado:** 3–5 minutos

## Idea central

Un proveedor adapta un almacén a una interfaz parecida al sistema de archivos. La
unidad ofrece un punto de entrada; no es necesariamente un disco.

## Libreto para microvideo

Abre `Env:`, `Variable:` y una unidad de archivos con `Get-ChildItem`. Distingue
proveedor, PSDrive, contenedor, elemento y propiedad. Explica que la consistencia
reduce vocabulario, pero los objetos y operaciones siguen siendo distintos. Presenta
`Get-PSProvider` y ayuda de categoría Provider. Cierra: interfaz común no significa
semántica idéntica.

## Comprobación rápida

¿Qué es `Env:`? Una PSDrive respaldada por el proveedor Environment.
