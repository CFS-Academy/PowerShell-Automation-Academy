# Laboratorio 2: Alimentar el módulo por pipeline

```powershell
'./docs','./scripts' | Get-CfsStaleFile -OlderThanDays 1 -Recurse |
  Group-Object SourceRoot
```

Predice cuántas veces corre `begin`, `process` y `end`. Compara invocación por parámetro
y pipeline, inspecciona el tipo de salida y confirma que cada objeto conserva `SourceRoot`.
