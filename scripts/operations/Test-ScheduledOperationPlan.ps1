<#
.SYNOPSIS
Valida lotes y programación sin crear jobs, tareas ni conexiones.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateScript({Test-Path -LiteralPath $_ -PathType Leaf})][string]$Path)
Set-StrictMode -Version Latest
$p=Get-Content -LiteralPath $Path -Raw|ConvertFrom-Json
$required='Purpose','Owner','ChangeTicket','ComputerName','BatchCount','ThrottleLimit','RetryCount','TimeoutMinutes','Schedule','IdentityMode','Approved','ReadOnly'
$missing=@($required|Where-Object{-not $p.PSObject.Properties[$_]})
if($missing.Count){throw "Faltan campos: $($missing -join ', ')."}
foreach($n in 'Purpose','Owner','ChangeTicket','Schedule','IdentityMode'){if([string]::IsNullOrWhiteSpace([string]$p.$n)){throw "$n es obligatorio."}}
if($p.ChangeTicket-notmatch'^CHG-[0-9]+$'){throw 'ChangeTicket inválido.'}
$targets=@($p.ComputerName);if(!$targets.Count-or $targets.Count-gt 500){throw 'Se requieren 1 a 500 destinos.'}
if($targets|Where-Object{$_-match'[*?]'}){throw 'Destinos explícitos requeridos.'}
if([int]$p.BatchCount-lt 1-or [int]$p.BatchCount-gt 10){throw 'BatchCount debe ser 1 a 10.'}
if([int]$p.ThrottleLimit-lt 1-or [int]$p.ThrottleLimit-gt 10){throw 'ThrottleLimit debe ser 1 a 10.'}
$aggregate=[int]$p.BatchCount*[int]$p.ThrottleLimit
if($aggregate-gt 100){throw 'Concurrencia agregada supera 100.'}
if([int]$p.RetryCount-lt 0-or [int]$p.RetryCount-gt 3){throw 'RetryCount debe ser 0 a 3.'}
if([int]$p.TimeoutMinutes-lt 1-or [int]$p.TimeoutMinutes-gt 120){throw 'TimeoutMinutes debe ser 1 a 120.'}
if($p.IdentityMode-notin'Integrated','ManagedIdentity','ServiceAccount','JEA'){throw 'IdentityMode no admitido.'}
if($p.PSObject.Properties.Name-match'Password|Token|Secret'){throw 'Campo de secreto prohibido.'}
if($p.Approved-isnot[bool]-or !$p.Approved){throw 'Approved debe ser true.'}
[pscustomobject]@{IsValid=$true;TargetCount=$targets.Count;AggregateConcurrency=$aggregate;RetryCount=[int]$p.RetryCount;RegistersTask=$false;StartsJob=$false;OpensConnection=$false}
