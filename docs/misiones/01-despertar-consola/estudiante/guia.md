# Guía del estudiante

## Regla de la misión

No uses un buscador para resolver los ejercicios iniciales. Trabaja con lo que
PowerShell puede descubrir en tu propia sesión.

## Ciclo de descubrimiento

1. Formula la tarea con verbo y recurso.
2. Encuentra candidatos con `Get-Command`.
3. Lee ayuda, ejemplos y parámetros con `Get-Help`.
4. Ejecuta primero una consulta sin cambios.
5. Envía el resultado a `Get-Member`.
6. Registra tipo, propiedades útiles, fuente y versión.

## Entregables

- Línea de tiempo explicada en seis hitos.
- Tabla anatómica de cinco comandos.
- Diario de diez consultas de descubrimiento.
- Informe de inventario generado por el script de apoyo.

## Seguridad

No eleves privilegios para superar un ejercicio de descubrimiento. No ejecutes verbos
de cambio por intuición. Si un ejemplo incluye `-WhatIf`, confirma en la ayuda que
el comando lo admite: el parámetro no existe universalmente.
