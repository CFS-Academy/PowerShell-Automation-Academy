# Laboratorio 2: Tratar el script como comando

## Objetivo

Descubrir y componer `Get-StaleFileInventory.ps1`.

```powershell
Get-Help ./scripts/scriptcraft/Get-StaleFileInventory.ps1 -Full
$items = ./scripts/scriptcraft/Get-StaleFileInventory.ps1 -Path ./docs -OlderThanDays 1 -Extension '.md' -Recurse -Verbose
$items | Get-Member
$items | Measure-Object -Property LengthBytes -Sum
```

1. Confirma que ayuda y parámetros coinciden.
2. Comprueba que `$items` sólo contiene objetos.
3. Examina tipos y propiedades.
4. Repite y compara conteo y rutas.

## Éxito

`Write-Verbose` no contamina salida y dos lecturas equivalentes producen el mismo conjunto.
