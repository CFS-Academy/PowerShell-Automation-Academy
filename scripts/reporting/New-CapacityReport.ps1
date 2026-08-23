[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path $_ -PathType Leaf })]
    [string]$InputPath,

    [Parameter(Mandatory)]
    [string]$OutputDirectory,

    [switch]$Force
)

$paths = @{
    Csv = Join-Path $OutputDirectory 'capacity.csv'
    Json = Join-Path $OutputDirectory 'capacity.json'
    Html = Join-Path $OutputDirectory 'capacity.html'
}
$existing = @($paths.Values | Where-Object { Test-Path $_ })
if ($existing.Count -and -not $Force) {
    throw "Output exists. Use -Force to replace: $($existing -join ', ')"
}
if (-not (Test-Path $OutputDirectory)) {
    $null = New-Item -ItemType Directory -Path $OutputDirectory
}

$generated = [datetimeoffset]::UtcNow
$model = @(Import-Csv $InputPath | ForEach-Object {
    $used = [long]$_.UsedBytes
    $capacity = [long]$_.CapacityBytes
    [pscustomobject]@{
        SchemaVersion = '1.0'
        Server = $_.Server
        Environment = $_.Environment
        UsedBytes = $used
        CapacityBytes = $capacity
        UsedGB = [math]::Round($used / 1GB, 2)
        CapacityGB = [math]::Round($capacity / 1GB, 2)
        UsagePercent = [math]::Round(100 * $used / $capacity, 2)
        ObservedAtUtc = ([datetimeoffset]$_.ObservedAtUtc).ToUniversalTime()
        GeneratedAtUtc = $generated
    }
})

$model | Export-Csv $paths.Csv -NoTypeInformation -Encoding utf8 -Force:$Force
$model | ConvertTo-Json -Depth 4 | Set-Content $paths.Json -Encoding utf8 -Force:$Force
$style = '<style>body{font-family:sans-serif}table{border-collapse:collapse}th,td{border:1px solid #999;padding:.4rem}</style>'
$model | Select-Object Server,Environment,UsedGB,CapacityGB,UsagePercent,ObservedAtUtc |
    ConvertTo-Html -Title 'Capacity report' -Head $style |
    Set-Content $paths.Html -Encoding utf8 -Force:$Force

[pscustomobject]@{
    SchemaVersion = '1.0'
    RowCount = $model.Count
    MaximumUsagePercent = ($model | Measure-Object UsagePercent -Maximum).Maximum
    CsvPath = (Resolve-Path $paths.Csv).Path
    JsonPath = (Resolve-Path $paths.Json).Path
    HtmlPath = (Resolve-Path $paths.Html).Path
}
