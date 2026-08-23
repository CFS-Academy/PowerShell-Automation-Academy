# Laboratorio 1: Modelo canónico

## Objetivo

Convertir datos importados en objetos tipados y documentados.

## Actividades

1. Importa `datos/capacidad.csv`.
2. Convierte bytes a Int64 y fecha a DateTimeOffset.
3. Calcula UsedGB, CapacityGB y UsagePercent.
4. Añade SchemaVersion y GeneratedAtUtc.
5. Comprueba tipos con `Get-Member`.
6. Conserva los bytes originales para auditoría.

## Aceptación

Las mediciones son numéricas, la fecha es inequívoca y cada unidad aparece en el
nombre o contrato.
