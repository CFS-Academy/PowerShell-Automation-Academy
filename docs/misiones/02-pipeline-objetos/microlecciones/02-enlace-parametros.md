# Microlección 2: Enlace de parámetros

**Tiempo estimado:** 3–5 minutos

## Idea central

El receptor debe tener un parámetro que acepte entrada del pipeline. PowerShell enlaza
por valor compatible y, cuando corresponde, por nombre de propiedad.

## Libreto para microvideo

Pregunta por qué dos comandos unidos no siempre cooperan. Lee `Get-Help -Full` y
localiza “Accept pipeline input”. Explica enlace por valor: el tipo completo encaja.
Después, enlace por nombre: una propiedad coincide con un parámetro receptor. Usa
`Get-Member` para inspeccionar el emisor y `Get-Command` para los parámetros del
receptor. Cierra: el guion no conecta intenciones; conecta contratos.

## Comprobación rápida

¿Cómo diagnosticar incompatibilidad? Compara tipo y propiedades de salida con tipo,
nombre y aceptación del parámetro de entrada.
