# Laboratorio 2: Consulta eficiente y trazable

## Objetivo

Consultar discos locales fijos con propiedades explícitas y conservar procedencia.

## Procedimiento

```powershell
$capturedAt = [datetime]::UtcNow
Get-CimInstance -ClassName Win32_LogicalDisk `
  -Property DeviceID,DriveType,Size,FreeSpace `
  -Filter 'DriveType = 3' |
  Select-Object @{n='ComputerName';e={$env:COMPUTERNAME}},
    @{n='CapturedAtUtc';e={$capturedAt}},DeviceID,Size,FreeSpace
```

1. Predice la cardinalidad antes de ejecutar.
2. Ejecuta sólo en Windows de laboratorio.
3. Compara con una consulta sin `-Filter` seguida por `Where-Object DriveType -eq 3`.
4. Explica cuál reduce datos antes de cruzar el límite del proveedor.

## Evidencia y éxito

Incluye comandos, conteos, procedencia y explicación. No uses `Format-Table` antes de
exportar o medir los objetos.
