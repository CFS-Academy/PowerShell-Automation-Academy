[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string[]]$CommandName
)

foreach ($name in $CommandName) {
    $commands = @(Get-Command -Name $name -ErrorAction SilentlyContinue)
    if (-not $commands.Count) {
        [pscustomobject]@{
            Name = $name
            Found = $false
            CommandType = $null
            Source = $null
            Version = $null
            OutputType = $null
        }
        continue
    }

    foreach ($command in $commands) {
        [pscustomobject]@{
            Name = $command.Name
            Found = $true
            CommandType = $command.CommandType
            Source = $command.Source
            Version = $command.Version
            OutputType = @($command.OutputType.Name) -join ', '
        }
    }
}
