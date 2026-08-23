# Microlección 4: ShouldProcess y cambios seguros

**Tiempo estimado:** 5 minutos

## Libreto

**0:00–0:50.** Una función que cambia estado declara
`[CmdletBinding(SupportsShouldProcess)]` para recibir `-WhatIf` y `-Confirm`.

**0:50–1:45.** Declarar soporte no basta. La operación destructiva debe ocurrir dentro de
`$PSCmdlet.ShouldProcess(target, action)`.

**1:45–2:40.** Haz descubrimiento y validación antes; llama ShouldProcess inmediatamente
antes del efecto. Describe destino y acción con precisión.

**2:40–3:35.** `-WhatIf` simula la decisión, no prueba permisos ni garantiza éxito futuro.
La operación real aún necesita validación posterior.

**3:35–5:00.** Las funciones `Get-*` no cambian estado y no necesitan ShouldProcess.

**Comprobación:** ¿qué error aparece si se declara soporte pero se omite la llamada?
