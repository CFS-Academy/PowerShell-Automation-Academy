# Microlección 1: El mapa de Remoting

**Tiempo estimado:** 4 minutos

## Resultado

Identificarás las capas que intervienen antes de ejecutar un comando remoto.

## Libreto

**0:00–0:40.** Remoting no significa “abrir PowerShell en otro equipo”. Es una operación
entre un cliente, un transporte, un servicio del destino y un endpoint autorizado.

**0:40–1:30.** En Windows, WS-Management y WinRM suelen transportar la solicitud. Desde
PowerShell 6 también existe transporte SSH. El transporte no decide qué comandos puedes usar.

**1:30–2:20.** El endpoint o configuración de sesión define quién puede conectarse y qué
entorno recibe. Autenticarse no garantiza autorización.

**2:20–3:15.** El bloque se ejecuta en el destino. El resultado viaja de regreso; conserva
procedencia como `PSComputerName`.

**3:15–4:00.** Antes de probar, dibuja origen, destino, nombre, puerto, transporte,
identidad y endpoint. Ese mapa convierte “Remoting falla” en hipótesis comprobables.

```powershell
Get-Help about_Remote
Get-Help about_Remote_Requirements
```

**Comprobación:** ¿qué diferencia hay entre transporte, identidad y endpoint?
