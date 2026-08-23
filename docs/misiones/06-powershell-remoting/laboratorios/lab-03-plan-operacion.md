# Laboratorio 3: Aprobar la operación

## Objetivo

Validar alcance y controles antes de abrir conexiones.

```powershell
./scripts/remoting/Test-RemotingPlan.ps1 -Path `
  ./docs/misiones/06-powershell-remoting/laboratorios/datos/plan-remoting.json
```

1. Ejecuta el plan válido y confirma `OpensConnection = False`.
2. Cambia `ReadOnly` a `false` y documenta el rechazo.
3. Prueba `ThrottleLimit` mayor que 10 y un destino `*`.
4. Restaura el plan.
5. Escribe pseudocódigo que cree sesiones, invoque, registre y cierre en `finally`.

## Éxito

Todas las variantes inseguras fallan con mensajes accionables y ninguna abre conexiones.
