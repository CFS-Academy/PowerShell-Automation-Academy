# Microlección 2: Tres formas de conexión

**Tiempo estimado:** 5 minutos

## Resultado

Elegirás interacción, conexión temporal o PSSession persistente según la tarea.

## Libreto

**0:00–0:50.** `Enter-PSSession` crea una experiencia interactiva uno-a-uno. Sirve para
investigar, no para convertir procedimientos repetibles en trabajo manual.

**0:50–1:50.** `Invoke-Command -ComputerName` crea una conexión temporal, ejecuta y cierra.
Es apropiada para una operación aislada en uno o varios destinos.

**1:50–2:50.** `New-PSSession` crea una conexión persistente. Varias invocaciones pueden
compartir variables, funciones y estado dentro de esa sesión.

**2:50–3:50.** Persistente no significa eterna. Conserva las sesiones en una variable,
inspecciona su estado y retíralas con `Remove-PSSession` en `finally`.

**3:50–5:00.** La mejor opción minimiza estado. Si una sola invocación resuelve la tarea,
no crees una sesión persistente; si varios pasos dependen entre sí, documenta por qué.

**Comprobación:** clasifica investigación puntual, consulta masiva y secuencia con estado.
