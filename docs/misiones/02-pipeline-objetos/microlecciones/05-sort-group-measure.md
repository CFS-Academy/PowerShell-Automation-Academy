# Microlección 5: Ordenar, agrupar y medir

**Tiempo estimado:** 3–5 minutos

## Idea central

Ordenar establece prioridad, agrupar revela distribución y medir resume magnitud.
Cada operación necesita una propiedad semántica y un tipo adecuados.

## Libreto para microvideo

Ordena procesos por `WorkingSet64` descendente y toma los cinco primeros. Agrupa un
inventario por estado y lee `Name` y `Count`. Mide suma, promedio, mínimo y máximo
sobre una propiedad numérica. Explica que ordenar puede almacenar toda la colección
y que valores nulos o texto producen resultados engañosos. Cierra: un resumen debe
conservar unidad, universo y momento de observación.

## Comprobación rápida

¿Por qué `Measure-Object` sin `-Property` no suma memoria? Porque solo cuenta objetos
si no se especifica una propiedad medible.
