<#
.SYNOPSIS
Valida un plan de cambio sin ejecutar ni contactar sistemas.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateScript({Test-Path -LiteralPath $_ -PathType Leaf})][string]$Path)
Set-StrictMode -Version Latest
$plan=Get-Content -LiteralPath $Path -Raw|ConvertFrom-Json
$required='Purpose','Owner','ChangeTicket','ComputerName','IdentityMode','SecretReference','Approved','Rollback','Validation'
$missing=@($required|Where-Object{-not $plan.PSObject.Properties[$_]})
if($missing.Count){throw "Faltan campos: $($missing -join ', ')."}
foreach($name in 'Purpose','Owner','ChangeTicket','Rollback','Validation'){if([string]::IsNullOrWhiteSpace([string]$plan.$name)){throw "$name es obligatorio."}}
if($plan.ChangeTicket -notmatch '^CHG-[0-9]+$'){throw 'ChangeTicket inválido.'}
$targets=@($plan.ComputerName);if(!$targets.Count-or $targets.Count-gt 10){throw 'Se requieren 1 a 10 destinos.'}
if($targets|Where-Object{$_ -match '[*?]'}){throw 'Los destinos deben ser explícitos.'}
if($plan.IdentityMode -notin 'Integrated','ManagedIdentity','Certificate','VaultReference'){throw 'IdentityMode no admitido.'}
if($plan.IdentityMode -eq 'VaultReference' -and [string]::IsNullOrWhiteSpace([string]$plan.SecretReference)){throw 'Falta referencia al vault.'}
if($plan.PSObject.Properties.Name -match 'Password|Token|SecretValue'){throw 'El plan contiene un campo de secreto prohibido.'}
if($plan.Approved -isnot [bool]-or !$plan.Approved){throw 'Approved debe ser true.'}
[pscustomobject]@{IsValid=$true;Ticket=$plan.ChangeTicket;TargetCount=$targets.Count;IdentityMode=$plan.IdentityMode;OpensConnection=$false;ExecutesChange=$false}
