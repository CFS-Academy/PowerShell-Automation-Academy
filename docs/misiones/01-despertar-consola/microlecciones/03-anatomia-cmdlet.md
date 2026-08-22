# Microlección 3: La gramática Verbo-Sustantivo

**Tiempo estimado:** 3–5 minutos

## Idea central

Los cmdlets usan nombres predecibles: el verbo expresa la acción y el sustantivo el
recurso. Los parámetros describen opciones; los argumentos aportan valores.

## Libreto para microvideo

Desarma `Get-Service -Name Spooler`. `Get` consulta, `Service` identifica el
recurso, `-Name` es parámetro y `Spooler` su argumento. Explica verbos aprobados,
PascalCase y sustantivo singular. Muestra que la sintaxis revela parámetros obligatorios,
opcionales, tipos y conjuntos compatibles. Introduce parámetros comunes. Cierra:
leer un comando es leer una oración administrativa estructurada.

## Ejemplo

`Restart-Service -Name Spooler -WhatIf` contiene intención de cambio y simulación.
No lo ejecutes en un sistema real sin comprender impacto y permisos.

## Comprobación rápida

En `Get-Process -Name pwsh`, ¿qué representa `pwsh`? El argumento del parámetro
`-Name`.
