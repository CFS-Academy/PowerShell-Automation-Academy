# Laboratorio 3: Validar una programación

```powershell
./scripts/operations/Test-ScheduledOperationPlan.ps1 -Path ./docs/misiones/11-operaciones-programadas/laboratorios/datos/plan-operacion.json
```

Prueba `BatchCount=20`, `ThrottleLimit=20`, `RetryCount=9`, destino `*` y
`Approved=false`. Ninguna variante debe registrar tareas ni abrir conexiones.
