# Microlección 5: Ayuda, alcance y requisitos

**Tiempo estimado:** 4 minutos

## Resultado

Harás que el script explique su contrato sin contaminar la sesión.

## Libreto

**0:00–0:50.** Ayuda basada en comentarios convierte `Get-Help ./Script.ps1 -Full` en
documentación operativa. Incluye resumen, descripción, parámetros y ejemplos.

**0:50–1:40.** Un ejemplo debe poder copiarse en laboratorio y mostrar resultado esperado,
no sólo repetir la sintaxis.

**1:40–2:30.** `#Requires` impide iniciar si falta versión o módulo. No instala ni corrige
requisitos; declara la precondición.

**2:30–3:15.** Los scripts tienen alcance propio. Evita `global:` y dot sourcing como
mecanismo rutinario: dejan estado después de terminar.

**3:15–4:00.** Revisa la ayuda con `Get-Help`, no sólo leyendo comentarios.

**Comprobación:** ¿qué problema resuelven ayuda, requisitos y alcance respectivamente?
