# Microlección 4: Ámbitos, argumentos y variables

**Tiempo estimado:** 5 minutos

## Resultado

Transferirás valores sin confundir el ámbito local con el remoto.

## Libreto

**0:00–0:50.** Un `ScriptBlock` remoto no lee automáticamente las variables de tu sesión
local. El mismo nombre puede existir con otro valor en el destino.

**0:50–1:50.** `$Using:nombre` captura el valor local y lo envía. Es una copia serializada,
no una referencia viva que el destino pueda modificar en el cliente.

**1:50–2:50.** Para contratos explícitos usa `param(...)` dentro del bloque y
`-ArgumentList`. Valida argumentos antes de construir la operación.

**2:50–3:50.** No construyas bloques con texto interpolado ni `Invoke-Expression`. Mantén
código fijo y datos separados para reducir errores e inyección.

**3:50–5:00.** En una PSSession persistente, las variables creadas remotamente pueden
permanecer para la siguiente invocación. Ese estado debe ser intencional.

```powershell
$serviceName = 'WinRM'
Invoke-Command -ComputerName 'SRV-LAB-01' -ScriptBlock {
  param($Name)
  Get-Service -Name $Name
} -ArgumentList $serviceName
```

**Comprobación:** ¿qué se copia con `Using:` y dónde vive el resultado?
