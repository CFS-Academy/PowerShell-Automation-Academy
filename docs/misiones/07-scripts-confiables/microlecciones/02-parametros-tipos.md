# Microlección 2: Parámetros, tipos y valores predeterminados

**Tiempo estimado:** 5 minutos

## Resultado

Diseñarás una interfaz explícita con `param()`.

## Libreto

**0:00–0:50.** Los parámetros convierten un archivo fijo en un comando. Decláralos al
inicio y usa nombres completos y coherentes con PowerShell.

**0:50–1:45.** Un tipo expresa intención y habilita conversión durante el enlace. Usa
`[string]`, `[int]`, `[datetime]` o `[switch]` cuando reduzcan ambigüedad.

**1:45–2:40.** `[Parameter(Mandatory)]` exige información sin inventar un valor. Un valor
predeterminado sólo es apropiado si es seguro en todos los contextos.

**2:40–3:35.** Prefiere parámetros con nombre. La posición ahorra caracteres, pero puede
ocultar errores al leer o modificar automatizaciones.

**3:35–5:00.** Un `[switch]` representa presencia o ausencia. No declares booleanos que
obliguen a escribir `-Option $true` cuando `-Option` comunica mejor.

```powershell
param(
  [Parameter(Mandatory)]
  [string]$Path,
  [ValidateRange(1,365)]
  [int]$OlderThanDays = 30,
  [switch]$Recurse
)
```

**Comprobación:** ¿cuándo un valor predeterminado se convierte en riesgo?
