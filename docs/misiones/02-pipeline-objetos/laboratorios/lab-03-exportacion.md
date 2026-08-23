# Laboratorio 3: Exportación verificable

## Objetivo

Generar y validar un CSV administrativo.

## Actividades

1. Ejecuta `New-PipelineInventoryReport.ps1` con los datos de laboratorio.
2. Confirma que el archivo no exista antes o usa `-Force` conscientemente.
3. Importa el resultado.
4. Verifica encabezados, cinco filas Production y orden descendente por CPU.
5. Demuestra en un archivo temporal por qué `Format-Table | Export-Csv` es incorrecto.

    ./scripts/pipeline/New-PipelineInventoryReport.ps1 -InputPath ./docs/misiones/02-pipeline-objetos/laboratorios/datos/servidores.csv -OutputPath ./artifacts/production.csv

## Aceptación

El informe contiene Name, Status, CpuPercent, MemoryGB y Owner; la validación se hace
sobre datos reimportados, no mediante inspección visual.
