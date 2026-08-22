# Microlección 6: Get-Member — ver los objetos

**Tiempo estimado:** 3–5 minutos

## Idea central

`Get-Member` muestra el tipo, las propiedades y los métodos de los objetos que
circulan por el pipeline. Es el puente entre ejecutar comandos y razonar con datos.

## Libreto para microvideo

Ejecuta `Get-Process | Get-Member`. Destaca `TypeName`, propiedades como
`Name` e `Id`, y métodos. Compara visualización con objeto: la tabla solo muestra
una selección, no toda la información disponible. Usa `-MemberType Property` y
`-Name *Time*`. Conecta descubrimiento: `Get-Command` encuentra, `Get-Help`
explica y `Get-Member` revela lo recibido. Cierra: el pipeline transporta objetos,
la pantalla solo presenta una vista.

## Comprobación rápida

¿Por qué no debes diseñar automatización copiando columnas visibles? Porque el objeto
puede contener propiedades diferentes o adicionales que deben explorarse explícitamente.
