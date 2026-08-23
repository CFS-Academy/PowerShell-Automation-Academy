# Microlección 2: Propiedades calculadas y unidades

**Tiempo estimado:** 3–5 minutos

## Idea central

Una propiedad calculada convierte datos técnicos en un contrato claro mediante
`Name`/`Label` y `Expression`, conservando un tipo adecuado.

## Libreto para microvideo

Convierte bytes a GB con una tabla hash en `Select-Object`. Nombra `MemoryGB`, redondea
solo para presentación y conserva el valor original si se analizará después. Trata
fechas como DateTime internamente y usa formato ISO 8601 en fronteras. Evita incluir
unidad solo en una etiqueta ambigua. Cierra: calcula una vez en el modelo, presenta
muchas veces.

## Comprobación rápida

¿Por qué no convertir todo a cadenas pronto? Se pierde ordenamiento, medición y
comparación por tipo.
