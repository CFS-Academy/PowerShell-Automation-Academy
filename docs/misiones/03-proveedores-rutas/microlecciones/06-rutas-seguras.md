# Microlección 6: Rutas seguras y portables

**Tiempo estimado:** 3–5 minutos

## Idea central

Construir, validar y resolver son operaciones distintas: `Join-Path` compone,
`Test-Path` comprueba y `Resolve-Path` obtiene coincidencias existentes.

## Libreto para microvideo

Contrasta concatenar cadenas con `Join-Path`. Valida existencia y `-PathType Leaf` o
`Container`. Usa `Resolve-Path` para convertir coincidencias en rutas concretas.
Explica que validar antes no elimina una carrera entre comprobación y uso. Prefiere
`$PSScriptRoot` para recursos junto al script y evita rutas personales codificadas.
Cierra registrando proveedor, ruta resuelta y propósito.

## Comprobación rápida

¿`Join-Path` garantiza existencia? No; solo combina según reglas del proveedor.
