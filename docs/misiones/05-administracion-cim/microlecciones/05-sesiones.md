# Microlección 5: Sesiones para administrar a escala

**Tiempo estimado:** 5 minutos

## Resultado

Crearás, reutilizarás y retirarás sesiones CIM con alcance explícito.

## Libreto

**0:00–0:45.** `-ComputerName` sirve para una consulta puntual. Una `CimSession` conserva configuración para varias operaciones y conecta cuando se necesita.

**0:45–1:45.** Crea sesiones sólo para destinos autorizados. DNS, autenticación, WinRM y firewall requieren diagnósticos distintos.

**1:45–2:45.** Reutiliza la sesión para clases distintas. El objeto se procesa localmente; no equivale a ejecutar dentro de una `PSSession`.

**2:45–3:45.** No embebas credenciales. Usa el contexto aprobado, secretos gestionados y mínimos privilegios.

**3:45–5:00.** Usa `try/finally` y `Remove-CimSession`. Cerrar recursos es parte de una operación limpia.

```powershell
$s = New-CimSession -ComputerName 'SRV-LAB-01'
try { Get-CimInstance Win32_OperatingSystem -CimSession $s }
finally { $s | Remove-CimSession }
```

**Comprobación:** ¿en qué difieren `CimSession` y `PSSession`?
