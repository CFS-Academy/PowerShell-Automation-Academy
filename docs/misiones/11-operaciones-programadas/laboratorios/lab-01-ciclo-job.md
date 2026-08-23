# Laboratorio 1: Ciclo completo de un job

```powershell
$job = Start-Job { Get-Date; [Environment]::MachineName }
$job | Wait-Job
$result = $job | Receive-Job
$job | Remove-Job
```

Registra estados, inspecciona objetos deserializados y confirma que el job se elimina
después de recibir. Compara `Receive-Job` con y sin `-Keep`.
