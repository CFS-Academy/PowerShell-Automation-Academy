# Laboratorio 2: Rutas y comodines

## Objetivo

Resolver rutas predecibles en un espacio aislado.

## Actividades

1. Crea manualmente una carpeta temporal con archivos `app.log`, `api.log` y
   `report[1].txt`.
2. Combina rutas con `Join-Path`.
3. Compara `-Path *.log` y `-LiteralPath 'report[1].txt'`.
4. Valida Leaf y Container con `Test-Path`.
5. Resuelve coincidencias y registra rutas completas.
6. Elimina la carpeta al finalizar.

## Aceptación

Explica por qué los corchetes cambian de significado entre Path y LiteralPath.
