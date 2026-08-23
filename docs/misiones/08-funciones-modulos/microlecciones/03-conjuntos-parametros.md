# Microlección 3: Conjuntos de parámetros

**Tiempo estimado:** 5 minutos

## Libreto

**0:00–0:50.** Dos formas válidas de identificar entrada no deben mezclarse. Los conjuntos
modelan contratos alternativos, por ejemplo `-Path` o `-LiteralPath`.

**0:50–1:45.** Asigna `ParameterSetName` y un `DefaultParameterSetName` seguro. Cada
conjunto necesita información suficiente para ser seleccionable.

**1:45–2:40.** Evita explosión combinatoria. Si ocho conjuntos intentan cubrir todas las
posibilidades, quizá la función tiene varias responsabilidades.

**2:40–3:35.** Inspecciona `$PSCmdlet.ParameterSetName` sólo cuando la implementación
necesita distinguir rutas; no dupliques toda la lógica.

**3:35–5:00.** Verifica sintaxis con `Get-Command -Syntax` y prueba combinaciones inválidas.

**Comprobación:** ¿por qué dos parámetros obligatorios alternativos requieren conjuntos?
