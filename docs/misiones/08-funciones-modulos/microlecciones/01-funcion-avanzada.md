# Microlección 1: De script a función avanzada

**Tiempo estimado:** 4 minutos

## Libreto

**0:00–0:50.** Un script es una unidad ejecutable; una función es una unidad componible
que puede convivir con otras dentro de un módulo.

**0:50–1:40.** Usa verbo aprobado y sustantivo singular. `Get-Verb` permite descubrir el
vocabulario y evita nombres que sorprenden al usuario.

**1:40–2:30.** `[CmdletBinding()]` aporta enlace avanzado, parámetros comunes y
`$PSCmdlet`. Conserva ayuda, validación y objetos de salida.

**2:30–3:20.** Una función pequeña tiene una responsabilidad. Divide helpers internos,
pero no exportes cada detalle.

**3:20–4:00.** Migrar no es envolver líneas con `function`: es preservar y probar contrato.

**Comprobación:** ¿qué parte del script debe permanecer observable tras migrar?
