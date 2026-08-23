function ConvertTo-CfsFileRecord {
    param([System.IO.FileInfo]$File, [string]$SourceRoot)
    [pscustomobject]@{
        PSTypeName = 'CfsFileTools.StaleFile'
        SourceRoot = $SourceRoot
        Path = $File.FullName
        LengthBytes = [long]$File.Length
        LastWriteTimeUtc = $File.LastWriteTimeUtc
        AgeDays = [math]::Floor(((Get-Date) - $File.LastWriteTime).TotalDays)
    }
}

function Get-CfsStaleFile {
    <#
    .SYNOPSIS
    Obtiene archivos anteriores a un umbral.
    .PARAMETER Path
    Uno o más directorios, aceptados también desde pipeline.
    .PARAMETER OlderThanDays
    Edad mínima entre 1 y 365 días.
    .PARAMETER Extension
    Extensión opcional con punto inicial.
    .PARAMETER Recurse
    Incluye subdirectorios.
    .EXAMPLE
    './docs','./scripts' | Get-CfsStaleFile -OlderThanDays 30 -Recurse
    #>
    [CmdletBinding(PositionalBinding = $false)]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
        [string[]]$Path,
        [ValidateRange(1,365)][int]$OlderThanDays = 30,
        [ValidatePattern('^\.[A-Za-z0-9]+$')][string]$Extension,
        [switch]$Recurse
    )
    begin { $cutoff = (Get-Date).AddDays(-$OlderThanDays) }
    process {
        foreach ($root in $Path) {
            $parameters = @{ LiteralPath=$root; File=$true; ErrorAction='Stop' }
            if ($Recurse) { $parameters.Recurse = $true }
            Get-ChildItem @parameters | Where-Object {
                $_.LastWriteTime -lt $cutoff -and (-not $Extension -or $_.Extension -eq $Extension)
            } | ForEach-Object { ConvertTo-CfsFileRecord -File $_ -SourceRoot $root }
        }
    }
}

Export-ModuleMember -Function Get-CfsStaleFile
