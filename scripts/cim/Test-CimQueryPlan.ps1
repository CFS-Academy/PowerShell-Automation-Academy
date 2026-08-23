<#
.SYNOPSIS
Valida un plan declarativo CIM sin conectarse a ningún equipo.
.DESCRIPTION
Comprueba propósito, espacio, clase, propiedades, destinos y sólo lectura.
.PARAMETER Path
Ruta al JSON del plan.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$Path
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$plan = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
$required = 'Purpose', 'Namespace', 'ClassName', 'Properties', 'ComputerName', 'ReadOnly'
$missing = @($required | Where-Object { -not $plan.PSObject.Properties[$_] })
if ($missing.Count -gt 0) { throw "Faltan campos obligatorios: $($missing -join ', ')." }
if ([string]::IsNullOrWhiteSpace([string]$plan.Purpose)) { throw 'Purpose no puede estar vacío.' }
if ([string]$plan.Namespace -notmatch '^root([/\\][A-Za-z0-9_]+)+$') { throw 'Namespace debe comenzar por root/.' }
if ([string]$plan.ClassName -notmatch '^[A-Za-z_][A-Za-z0-9_]*$') { throw 'ClassName contiene caracteres no permitidos.' }
if (@($plan.Properties).Count -eq 0) { throw 'Properties requiere al menos una propiedad.' }
if (@($plan.Properties | Where-Object { [string]::IsNullOrWhiteSpace([string]$_) }).Count -gt 0) { throw 'Properties contiene un valor vacío.' }
if (@($plan.ComputerName).Count -eq 0) { throw 'ComputerName requiere un destino.' }
if ($plan.ReadOnly -isnot [bool] -or -not $plan.ReadOnly) { throw 'ReadOnly debe ser true.' }

[pscustomobject]@{
    IsValid = $true
    Purpose = [string]$plan.Purpose
    Namespace = [string]$plan.Namespace
    ClassName = [string]$plan.ClassName
    PropertyCount = @($plan.Properties).Count
    TargetCount = @($plan.ComputerName).Count
    HasFilter = -not [string]::IsNullOrWhiteSpace([string]$plan.Filter)
    OpensConnection = $false
}
