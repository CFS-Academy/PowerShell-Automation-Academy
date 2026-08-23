# Guía del instructor

## Facilitación

- Compare ejecutar un script con importar una API.
- Trace un objeto por `process` y mida streaming.
- Muestre `Get-Command -Module CfsFileTools` para auditar superficie.
- Intente llamar al helper privado desde el consumidor.
- Explique ShouldProcess con pseudocódigo; el módulo de laboratorio sólo consulta.

## Aprobación

El manifiesto pasa `Test-ModuleManifest`, exporta un nombre explícito y no exporta
variables ni alias. La función acepta rutas directas y por pipeline, devuelve objetos y
la ayuda es visible después de importar.
