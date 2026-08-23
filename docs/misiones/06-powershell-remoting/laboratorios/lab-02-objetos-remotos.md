# Laboratorio 2: Diseñar el objeto de regreso

## Objetivo

Comparar un objeto remoto vivo con su captura deserializada en hosts autorizados.

```powershell
$result = Invoke-Command -ComputerName 'SRV-LAB-01' -ScriptBlock {
  $os = Get-CimInstance Win32_OperatingSystem
  [pscustomobject]@{
    Host = $env:COMPUTERNAME
    Caption = $os.Caption
    Version = $os.Version
    CapturedAtUtc = [datetime]::UtcNow
  }
}
$result | Get-Member
$result | Select-Object Host,Caption,Version,CapturedAtUtc,PSComputerName
```

1. Predice qué propiedades agrega Remoting.
2. Ejecuta sólo en laboratorio configurado.
3. Explica por qué se proyectó el resultado en el destino.
4. Conserva el tipo y la procedencia como evidencia.

## Éxito

No se invocan métodos localmente sobre capturas ni se formatea dentro del bloque remoto.
