# Laboratorio 1: Elegir la conexión correcta

## Objetivo

Justificar la forma de Remoting para cuatro tareas sin conectarse.

## Escenarios

1. Investigar interactivamente un único servidor.
2. Obtener versión de PowerShell de doce servidores una vez.
3. Importar datos, calcular y consultar una variable en tres pasos dependientes.
4. Ejecutar cada noche una comprobación no interactiva e idempotente.

## Procedimiento

Construye una matriz con herramienta, temporal/persistente, cardinalidad, estado,
limpieza y riesgo. Elige entre `Enter-PSSession`, `Invoke-Command -ComputerName`,
`New-PSSession` o un diseño programado posterior.

## Éxito

Cada elección minimiza estado y explica por qué se descartaron las alternativas.
