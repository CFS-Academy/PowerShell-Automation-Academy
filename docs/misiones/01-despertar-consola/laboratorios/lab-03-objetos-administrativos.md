# Laboratorio 3: Objetos administrativos

## Objetivo

Explorar la estructura real de resultados administrativos.

## Actividades

1. Envía `Get-Process` a `Get-Member`.
2. Registra el primer `TypeName`.
3. Lista solo propiedades.
4. Busca miembros relacionados con nombre, identificador y tiempo.
5. Compara propiedades descubiertas con columnas visibles.
6. Ejecuta `Get-DiscoveryInventory.ps1` sobre tres comandos seguros.

    ./scripts/discovery/Get-DiscoveryInventory.ps1 -CommandName Get-Process,Get-Service,Get-Date

## Evidencia

Entrega el inventario y explica la diferencia entre objeto y representación.

## Aceptación

El estudiante identifica al menos una propiedad útil que la vista predeterminada no
muestra y no invoca métodos que cambien estado.
