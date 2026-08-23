# Microlección 2: Pipeline y bloques de procesamiento

**Tiempo estimado:** 5 minutos

## Libreto

**0:00–0:50.** `begin` se ejecuta una vez para preparar recursos; `process` una vez por
objeto recibido; `end` una vez para finalizar.

**0:50–1:45.** Marca `ValueFromPipeline` o `ValueFromPipelineByPropertyName` sólo cuando
el contrato sea claro. El nombre y tipo influyen en el enlace.

**1:45–2:40.** No acumules todo el pipeline si puedes emitir objeto por objeto. El
streaming reduce memoria y permite que el siguiente comando empiece antes.

**2:40–3:35.** Recursos abiertos en `begin` deben cerrarse incluso si se interrumpe.
PowerShell 7.3 añadió `clean`, pero diseña compatibilidad según la versión soportada.

**3:35–5:00.** Prueba invocación directa, varios valores y pipeline vacío.

**Comprobación:** ¿cuántas veces corre cada bloque para diez objetos?
