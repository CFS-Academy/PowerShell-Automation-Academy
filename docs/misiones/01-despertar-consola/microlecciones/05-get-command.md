# Microlección 5: Get-Command — descubrir

**Tiempo estimado:** 3–5 minutos

## Idea central

`Get-Command` descubre las capacidades disponibles en la sesión por nombre, verbo,
sustantivo, módulo, tipo y parámetros.

## Libreto para microvideo

Plantea “necesito administrar servicios” sin buscar una receta web. Usa
`Get-Command -Noun Service`, luego `-Verb Get` y comodines como
`Get-Command *Event*`. Examina `CommandType`, `Source` y `Version`. Advierte
que alias, funciones, cmdlets y aplicaciones pueden compartir nombre; `-All` ayuda
a detectar precedencia. Conecta el comando hallado con `Get-Help`. Cierra:
descubrir localmente respeta módulos y versiones realmente instalados.

## Comprobación rápida

¿Cómo buscarías comandos de consulta relacionados con procesos?
`Get-Command -Verb Get -Noun *Process*`.
