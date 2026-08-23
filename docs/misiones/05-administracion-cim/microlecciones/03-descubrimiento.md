# Microlección 3: Descubrir antes de consultar

**Tiempo estimado:** 5 minutos

## Resultado

Usarás `Get-CimClass` para encontrar contratos administrables sin memorizar catálogos.

## Libreto

**0:00–0:45.** Empieza por una pregunta administrativa: “¿qué evidencia demuestra la versión del sistema operativo?”.

**0:45–1:45.** Busca por nombre con comodines y reduce por propiedad o método. Examina `CimClassProperties` y `CimClassMethods`.

**1:45–2:45.** Confirma el espacio de nombres. Dos clases iguales en catálogos distintos no deben asumirse intercambiables.

**2:45–3:45.** Identifica claves, tipos y cardinalidad. Un sistema operativo suele devolver una instancia; una clase de disco puede devolver varias.

**3:45–5:00.** Conserva una ficha de descubrimiento para evitar propiedades inexistentes y hacer revisable el diseño.

```powershell
Get-CimClass -ClassName '*OperatingSystem*'
Get-CimClass -ClassName Win32_OperatingSystem -PropertyName Caption
```

**Comprobación:** ¿qué cuatro datos registrarías antes de `Get-CimInstance`?
