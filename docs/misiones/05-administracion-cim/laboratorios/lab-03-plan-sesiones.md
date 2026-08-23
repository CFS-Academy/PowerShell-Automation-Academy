# Laboratorio 3: Aprobar un plan antes de escalar

## Objetivo

Validar un contrato multiequipo sin abrir conexiones.

## Procedimiento

```powershell
./scripts/cim/Test-CimQueryPlan.ps1 `
  -Path ./docs/misiones/05-administracion-cim/laboratorios/datos/plan-cim.json
```

1. Revisa el JSON y predice el resultado.
2. Ejecuta el validador; confirma que no importa `CimCmdlets` ni conecta destinos.
3. Elimina `Properties` o cambia `ReadOnly` a `false`; documenta el rechazo.
4. Restaura el archivo y añade un destino de laboratorio ficticio.
5. Diseña pseudocódigo con `New-CimSession`, `try/finally` y errores por destino.

## Criterio de éxito

El plan válido produce un objeto con `IsValid = True`; cada mutación insegura falla con
un mensaje accionable. No se establece ninguna conexión.
