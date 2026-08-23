# Microlección 4: Elementos y propiedades

**Tiempo estimado:** 3–5 minutos

## Idea central

`Get-Item` opera sobre un elemento; `Get-ChildItem` enumera contenido. Las propiedades
del proveedor pueden requerir `Get-ItemProperty` y no siempre son elementos hijos.

## Libreto para microvideo

Compara un archivo, una variable y, en Windows, una clave de registro. Usa
`Get-Member` para revelar tipos. Explica que valores del registro son propiedades de
la clave, no hijos. Separa verbos de consulta de `New`, `Set`, `Remove` y `Clear`.
Introduce `-WhatIf` solo después de confirmar soporte. Cierra: mismo cmdlet, objetos
y efectos distintos.

## Comprobación rápida

¿Por qué `Get-ChildItem` no garantiza listar todas las “cosas” internas? Porque el
proveedor decide qué representa como hijo y qué como propiedad.
