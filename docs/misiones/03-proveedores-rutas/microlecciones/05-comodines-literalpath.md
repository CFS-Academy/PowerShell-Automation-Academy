# Microlección 5: Comodines y rutas literales

**Tiempo estimado:** 3–5 minutos

## Idea central

`*`, `?` y `[]` forman patrones. `-Path` puede interpretarlos; `-LiteralPath` trata
el valor exactamente como fue escrito.

## Libreto para microvideo

Busca `*.log` y explica cero o más caracteres. Añade `?` y rangos. Crea mentalmente
el archivo `report[1].txt`: con `-Path` los corchetes son patrón; con `-LiteralPath`
son parte del nombre. Distingue comodines de expresiones regulares. Advierte que la
compatibilidad depende del parámetro y proveedor. Cierra eligiendo literal para rutas
recibidas como datos.

## Comprobación rápida

¿Qué usar con un nombre que contiene corchetes? `-LiteralPath`, salvo que se busque
deliberadamente un patrón.
