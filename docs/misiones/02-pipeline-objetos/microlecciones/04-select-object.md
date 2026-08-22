# Microlección 4: Seleccionar y calcular

**Tiempo estimado:** 3–5 minutos

## Idea central

`Select-Object` elige posiciones o construye objetos con propiedades específicas.
`-ExpandProperty` devuelve el valor de una propiedad, no el mismo objeto reducido.

## Libreto para microvideo

Compara `Select-Object -First 5` con `-Property Name,Id`. Inspecciona el nuevo tipo
y sus propiedades. Luego usa una propiedad calculada para convertir bytes a MB con
nombre explícito. Demuestra `-ExpandProperty Name` y explica por qué downstream recibe
cadenas. Advierte que seleccionar pronto puede eliminar propiedades necesarias.
Cierra diseñando primero el contrato de salida.

## Comprobación rápida

¿Qué diferencia hay entre `-Property Name` y `-ExpandProperty Name`? El primero
produce objetos con propiedad Name; el segundo emite sus valores.
