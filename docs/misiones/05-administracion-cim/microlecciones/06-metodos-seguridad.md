# Microlección 6: Métodos, riesgo y evidencia

**Tiempo estimado:** 4 minutos

## Resultado

Separarás descubrimiento y lectura de las operaciones que cambian estado.

## Libreto

**0:00–0:50.** Una propiedad describe; un método actúa. `Invoke-CimMethod` puede iniciar procesos, detener servicios o reiniciar equipos según la clase.

**0:50–1:40.** `Get-CimClass` descubre métodos, pero su disponibilidad no garantiza que sean seguros, idempotentes ni autorizados.

**1:40–2:30.** Documenta impacto, argumentos, permisos, ventana, destinos, reversión y éxito. Comprueba si existe `-WhatIf`; no lo supongas.

**2:30–3:20.** Separa inventario de cambio. Registra el código de retorno y vuelve a consultar el estado.

**3:20–4:00.** Esta misión termina en modo lectura: debes demostrar qué observaste sin causar cambios accidentales.

```powershell
(Get-CimClass Win32_Process).CimClassMethods.Keys
Get-Help Invoke-CimMethod -Full
```

**Comprobación:** ¿qué controles exigirías antes de autorizar un método CIM?
