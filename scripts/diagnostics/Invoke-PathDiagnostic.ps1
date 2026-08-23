<#
.SYNOPSIS
Diagnostica rutas y registra un evento JSON por elemento.
#>
[CmdletBinding()]
param(
 [Parameter(Mandatory)][string[]]$Path,
 [Parameter(Mandatory)][string]$LogPath
)
Set-StrictMode -Version Latest
$correlationId=[guid]::NewGuid().ToString()
foreach($item in $Path){
 $event=[ordered]@{TimestampUtc=[datetime]::UtcNow;CorrelationId=$correlationId;Operation='GetItem';Item=$item;Level='Information';Succeeded=$false;ErrorId=$null}
 try{
  $value=Get-Item -LiteralPath $item -ErrorAction Stop
  $event.Succeeded=$true
  [pscustomobject]@{Path=$value.FullName;Succeeded=$true;CorrelationId=$correlationId;ErrorId=$null}
 }catch{
  $event.Level='Error';$event.ErrorId=$_.FullyQualifiedErrorId
  [pscustomobject]@{Path=$item;Succeeded=$false;CorrelationId=$correlationId;ErrorId=$_.FullyQualifiedErrorId}
 }finally{
  $event|ConvertTo-Json -Compress|Add-Content -LiteralPath $LogPath -Encoding utf8
 }
}
