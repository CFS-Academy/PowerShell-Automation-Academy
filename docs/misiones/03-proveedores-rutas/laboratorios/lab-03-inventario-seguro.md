# Laboratorio 3: Inventario seguro de rutas

## Objetivo

Validar rutas sin cambiar datos ni depender de la ubicación actual.

    ./scripts/providers/Test-ProviderPathInventory.ps1 -Path ./README.md,Env:PATH,Variable:PSVersionTable

## Actividades

1. Ejecuta el script desde dos ubicaciones usando rutas absolutas para comparar.
2. Revisa Provider, Exists, PathType y ResolvedPath.
3. Añade una ruta inexistente y otra con comodín.
4. Explica qué resultados dependen de plataforma.

## Aceptación

El inventario distingue inexistencia, literal y patrón; no modifica proveedores.
