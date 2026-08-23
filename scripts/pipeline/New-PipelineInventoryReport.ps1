[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path $_ -PathType Leaf })]
    [string]$InputPath,

    [Parameter(Mandatory)]
    [string]$OutputPath,

    [switch]$Force
)

if ((Test-Path $OutputPath) -and -not $Force) {
    throw "Output exists. Use -Force to replace it: $OutputPath"
}

$parent = Split-Path -Parent $OutputPath
if ($parent -and -not (Test-Path $parent)) {
    $null = New-Item -ItemType Directory -Path $parent
}

$report = Import-Csv $InputPath |
    Where-Object Environment -eq 'Production' |
    ForEach-Object {
        [pscustomobject]@{
            Name = $_.Name
            Status = $_.Status
            CpuPercent = [int]$_.CpuPercent
            MemoryGB = [int]$_.MemoryGB
            Owner = $_.Owner
        }
    } |
    Sort-Object CpuPercent -Descending

$report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding utf8
[pscustomobject]@{
    OutputPath = (Resolve-Path $OutputPath).Path
    RowCount = @($report).Count
    HighestCpu = @($report)[0].CpuPercent
    Columns = @($report[0].PSObject.Properties.Name)
}
