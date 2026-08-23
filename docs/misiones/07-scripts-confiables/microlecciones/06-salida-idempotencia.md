# Microlección 6: Salida, efectos e idempotencia

**Tiempo estimado:** 5 minutos

## Resultado

Diseñarás una herramienta que pueda componerse, repetirse y verificarse.

## Libreto

**0:00–0:50.** Todo lo emitido al success stream es salida. Texto de depuración accidental
puede romper un CSV, una asignación o una prueba.

**0:50–1:40.** Devuelve objetos con nombres, tipos y unidades estables. Formatea sólo en
la interfaz humana que consume el resultado.

**1:40–2:30.** Un script idempotente converge al estado deseado o produce la misma
observación al repetirse. Antes de cambiar, compara estado actual y esperado.

**2:30–3:20.** Para efectos, diseña confirmación y `ShouldProcess` cuando corresponda.
Esta misión utiliza sólo lectura; no simules seguridad con un switch casero.

**3:20–4:10.** Usa `throw` para condiciones que impiden cumplir el contrato. Los códigos
de salida interesan especialmente cuando un proceso externo invoca PowerShell.

**4:10–5:00.** Prueba salida, error y repetición. “No lanzó error” no demuestra exactitud.

**Comprobación:** ¿qué hace que un objeto sea un contrato mejor que texto formateado?
