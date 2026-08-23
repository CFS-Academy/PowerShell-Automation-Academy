<#
.SYNOPSIS
Obtiene un inventario de archivos anteriores a un umbral.
.DESCRIPTION
Consulta una ruta sin modificarla y devuelve objetos con tamaño, fecha y edad.
.PARAMETER Path
Directorio existente que se examinará.
.PARAMETER OlderThanDays
Edad mínima en días, entre 1 y 365.
.PARAMETER Extension
Extensión opcional con punto inicial, por ejemplo .md.
.PARAMETER Recurse
Incluye subdirectorios.
.EXAMPLE
./Get-StaleFileInventory.ps1 -Path ./docs -OlderThanDays 30 -Extension .md -Recurse
#>
[CmdletBinding(PositionalBinding = $false)]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Path,

    [ValidateRange(1, 365)]
    [int]$OlderThanDays = 30,

    [ValidatePattern('^\.[A-Za-z0-9]+$')]
    [string]$Extension,

    [switch]$Recurse
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$cutoff = (Get-Date).AddDays(-$OlderThanDays)
$parameters = @{
    LiteralPath = $Path
    File = $true
    ErrorAction = 'Stop'
}
if ($Recurse) { $parameters.Recurse = $true }

Write-Verbose "Buscando archivos anteriores a $($cutoff.ToString('o'))."
Get-ChildItem @parameters |
    Where-Object {
        $_.LastWriteTime -lt $cutoff -and
        (-not $Extension -or $_.Extension -eq $Extension)
    } |
    ForEach-Object {
        [pscustomobject]@{
            Path = $_.FullName
            LengthBytes = [long]$_.Length
            LastWriteTimeUtc = $_.LastWriteTimeUtc
            AgeDays = [math]::Floor(((Get-Date) - $_.LastWriteTime).TotalDays)
        }
    }
