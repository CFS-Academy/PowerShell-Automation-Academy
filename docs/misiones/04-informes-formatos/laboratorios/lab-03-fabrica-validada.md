# Laboratorio 3: Fábrica validada

## Objetivo

Ejecutar y comprobar una generación multiformato.

    ./scripts/reporting/New-CapacityReport.ps1 -InputPath ./docs/misiones/04-informes-formatos/laboratorios/datos/capacidad.csv -OutputDirectory ./artifacts/capacity

## Actividades

1. Ejecuta el script en una ruta nueva.
2. Revisa el manifiesto de resultados.
3. Reimporta CSV y JSON.
4. Comprueba cuatro filas, esquema v1 y máximo 75%.
5. Confirma que HTML contiene cuatro servidores.
6. Repite sin `-Force` y verifica que protege artefactos existentes.

## Aceptación

Las tres salidas nacen del mismo modelo y las comprobaciones fallan ante divergencia.
