[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$Path
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$dossier = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
$required = @(
    'Project', 'Owner', 'BusinessQuestion', 'Scope', 'DataClasses',
    'OutputFormats', 'IdentityMode', 'ReadOnly', 'Approved', 'ChangeTicket',
    'BatchSize', 'ThrottleLimit', 'RetryCount', 'TimeoutMinutes',
    'HasRollback', 'HasRunbook', 'HasRetentionPolicy',
    'HasAcceptanceCriteria', 'HasPilotEvidence'
)
$missing = @($required | Where-Object { $_ -notin $dossier.PSObject.Properties.Name })
if ($missing.Count -gt 0) {
    throw "Missing required fields: $($missing -join ', ')"
}

$secretNames = '(?i)password|passwd|secret|token|apikey|credential'
$secrets = @($dossier.PSObject.Properties.Name | Where-Object { $_ -match $secretNames })
if ($secrets.Count -gt 0) {
    throw "Secret-like fields are prohibited: $($secrets -join ', ')"
}

if (-not $dossier.ReadOnly) { throw 'The operation must be read-only.' }
if (-not $dossier.Approved) { throw 'The dossier must be approved.' }
if (-not $dossier.Scope -or @($dossier.Scope).Count -gt 25) { throw 'Scope must contain 1 to 25 targets.' }
if (@($dossier.Scope | Where-Object { $_ -match '[*?\[\]]' }).Count -gt 0) { throw 'Wildcards are prohibited in Scope.' }
if ($dossier.BatchSize -lt 1 -or $dossier.BatchSize -gt 10) { throw 'BatchSize must be between 1 and 10.' }
if ($dossier.ThrottleLimit -lt 1 -or $dossier.ThrottleLimit -gt 10) { throw 'ThrottleLimit must be between 1 and 10.' }
if ($dossier.RetryCount -lt 0 -or $dossier.RetryCount -gt 3) { throw 'RetryCount must be between 0 and 3.' }
if ($dossier.TimeoutMinutes -lt 1 -or $dossier.TimeoutMinutes -gt 120) { throw 'TimeoutMinutes must be between 1 and 120.' }

$gateFields = @('Approved', 'HasAcceptanceCriteria', 'HasPilotEvidence', 'HasRunbook', 'HasRollback')
$closedGates = @($gateFields | Where-Object { -not $dossier.$_ })
if ($closedGates.Count -gt 0) {
    throw "Required gates are not satisfied: $($closedGates -join ', ')"
}
if (-not $dossier.HasRetentionPolicy) { throw 'A retention policy is required.' }

[pscustomobject]@{
    IsValid             = $true
    Project             = $dossier.Project
    ScopeCount          = @($dossier.Scope).Count
    GateCount           = $gateFields.Count
    AggregateConcurrency = [Math]::Min([int]$dossier.BatchSize, [int]$dossier.ThrottleLimit)
    OpensConnection     = $false
    ExecutesChange      = $false
    RegistersTask       = $false
}
