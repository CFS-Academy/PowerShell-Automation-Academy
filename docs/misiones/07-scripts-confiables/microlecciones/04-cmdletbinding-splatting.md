# Microlección 4: Comportarse como un cmdlet

**Tiempo estimado:** 5 minutos

## Resultado

Usarás parámetros comunes y splatting para crear llamadas legibles.

## Libreto

**0:00–0:50.** `[CmdletBinding()]` convierte el script en comando avanzado y agrega
parámetros comunes como `-Verbose` y `-ErrorAction`.

**0:50–1:40.** `Write-Verbose` explica decisiones sin contaminar la salida normal. El
usuario decide cuándo verla con `-Verbose`.

**1:40–2:30.** Splatting reúne parámetros en una tabla hash. Hace legibles llamadas
largas y permite agregar opciones condicionales sin construir texto ejecutable.

**2:30–3:20.** No uses `Write-Host` para datos que otro comando necesita. Emite objetos
al success stream y reserva mensajes para streams adecuados.

**3:20–4:10.** Respeta `-ErrorAction` cuando sea posible. No captures toda excepción para
ocultarla o reemplazarla con texto.

**4:10–5:00.** La próxima misión llevará este patrón a funciones avanzadas y módulos.

**Comprobación:** ¿por qué splatting es más seguro que construir una cadena?
