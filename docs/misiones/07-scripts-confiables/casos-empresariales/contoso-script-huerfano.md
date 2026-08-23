# Caso empresarial: El script huérfano de Contoso

## Situación

`Cleanup.ps1` contiene una ruta fija, elimina archivos antiguos, imprime con
`Write-Host`, cambia una variable global y oculta errores. Nadie sabe simularlo.

## Desafío

Diseña su sustitución sin implementar eliminación: separa inventario de cambio, define
parámetros y validaciones, propone objeto de salida y ayuda, establece pruebas e
idempotencia, y explica la futura adopción de `SupportsShouldProcess`.

## Decisión esperada

Publicar primero inventario de sólo lectura. La futura herramienta de cambio tendrá otro
nombre, compara estado, admite `-WhatIf` mediante `SupportsShouldProcess`, registra cada
decisión y no usa estado global.
