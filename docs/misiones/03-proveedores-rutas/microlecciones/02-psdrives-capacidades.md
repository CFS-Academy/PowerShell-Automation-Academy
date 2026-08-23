# Microlección 2: PSDrives y capacidades

**Tiempo estimado:** 3–5 minutos

## Idea central

`Get-PSDrive` muestra puntos de entrada de la sesión. Cada proveedor decide qué
cmdlets, capacidades y parámetros dinámicos admite.

## Libreto para microvideo

Relaciona `Get-PSProvider` con `Get-PSDrive`. Examina Provider, Root y CurrentLocation.
Compara FileSystem, Environment y Variable; en Windows, añade Registry y Certificate.
Usa `Get-Help <Proveedor>` para descubrir comportamiento. Explica parámetros dinámicos:
aparecen solo en el contexto que los aporta. Cierra verificando capacidades antes de
reutilizar una receta.

## Comprobación rápida

¿Por qué un parámetro puede aparecer solo en `Cert:`? Porque el proveedor lo añade
dinámicamente para ese almacén.
