[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string[]]$Path,

    [switch]$Literal
)

foreach ($candidate in $Path) {
    $testParameters = if ($Literal) {
        @{ LiteralPath = $candidate }
    } else {
        @{ Path = $candidate }
    }
    $exists = Test-Path @testParameters
    $resolved = if ($exists) {
        if ($Literal) {
            @(Resolve-Path -LiteralPath $candidate -ErrorAction SilentlyContinue)
        } else {
            @(Resolve-Path -Path $candidate -ErrorAction SilentlyContinue)
        }
    } else { @() }
    $items = if ($exists) {
        if ($Literal) {
            @(Get-Item -LiteralPath $candidate -ErrorAction SilentlyContinue)
        } else {
            @(Get-Item -Path $candidate -ErrorAction SilentlyContinue)
        }
    } else { @() }

    [pscustomobject]@{
        InputPath = $candidate
        Literal = [bool]$Literal
        Exists = $exists
        MatchCount = $resolved.Count
        Provider = @($items | ForEach-Object PSProvider | Select-Object -ExpandProperty Name -Unique) -join ', '
        PathType = if (-not $exists) { 'Missing' }
            elseif (Test-Path @testParameters -PathType Container) { 'Container' }
            elseif (Test-Path @testParameters -PathType Leaf) { 'Leaf' }
            else { 'Other' }
        ResolvedPath = @($resolved.Path) -join '; '
    }
}
