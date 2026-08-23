# Microlección 1: Del legado WMI al modelo CIM

**Tiempo estimado:** 4 minutos

## Resultado

Explicarás por qué CIM es el vocabulario del modelo y WMI su implementación en Windows.

## Libreto

**0:00–0:40 — La necesidad.** Una consola puede listar procesos, pero administrar una empresa exige una representación común de equipos, discos, servicios y aplicaciones.

**0:40–1:40 — Las capas.** DMTF define CIM como modelo estándar. Microsoft implementa ese modelo mediante WMI. Los proveedores publican datos y PowerShell los consume con cmdlets CIM.

**1:40–2:40 — El cambio.** Los cmdlets WMI heredados dependen de DCOM y no existen en PowerShell moderno. Desde PowerShell 3.0, los cmdlets CIM ofrecen una interfaz coherente y pueden usar WS-Management para destinos remotos.

**2:40–3:30 — Decisión profesional.** Un guion nuevo comienza con `Get-CimClass` y `Get-CimInstance`. Un guion antiguo con `Get-WmiObject` se migra después de comprobar clases, filtros, credenciales y comportamiento remoto.

**3:30–4:00 — Cierre.** CIM no es un comando: es el mapa. WMI aporta los datos de Windows y PowerShell convierte el mapa en administración observable.

```powershell
Get-Command -Module CimCmdlets
Get-Help Get-CimInstance -Online
```

**Comprobación:** ¿qué es estándar, qué es implementación y qué es interfaz?
