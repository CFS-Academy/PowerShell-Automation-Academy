<#
.SYNOPSIS
Valida un plan de PowerShell Remoting sin abrir conexiones.
.DESCRIPTION
Rechaza alcance excesivo, comodines, cambios y contratos incompletos.
.PARAMETER Path
Ruta al archivo JSON.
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
$required = 'Purpose','Owner','ComputerName','Transport','ConfigurationName',
  'ConnectionMode','ThrottleLimit','ReadOnly'
$missing = @($required | Where-Object { -not $plan.PSObject.Properties[$_] })
if ($missing.Count) { throw "Faltan campos: $($missing -join ', ')." }
if ([string]::IsNullOrWhiteSpace([string]$plan.Purpose)) { throw 'Purpose es obligatorio.' }
if ([string]::IsNullOrWhiteSpace([string]$plan.Owner)) { throw 'Owner es obligatorio.' }
$targets = @($plan.ComputerName)
if (-not $targets.Count -or $targets.Count -gt 20) { throw 'ComputerName requiere entre 1 y 20 destinos.' }
if ($targets | Where-Object { $_ -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]*$' -or $_ -match '[*?]' }) {
    throw 'ComputerName contiene un destino no explícito.'
}
if ($plan.Transport -notin 'WSMan','SSH') { throw 'Transport debe ser WSMan o SSH.' }
if ($plan.ConnectionMode -notin 'Temporary','Persistent') { throw 'ConnectionMode no admitido.' }
if ([int]$plan.ThrottleLimit -lt 1 -or [int]$plan.ThrottleLimit -gt 10) {
    throw 'ThrottleLimit debe estar entre 1 y 10.'
}
if ($plan.ReadOnly -isnot [bool] -or -not $plan.ReadOnly) { throw 'ReadOnly debe ser true.' }

[pscustomobject]@{
    IsValid = $true
    Purpose = [string]$plan.Purpose
    Owner = [string]$plan.Owner
    TargetCount = $targets.Count
    Transport = [string]$plan.Transport
    ConnectionMode = [string]$plan.ConnectionMode
    ThrottleLimit = [int]$plan.ThrottleLimit
    OpensConnection = $false
}
