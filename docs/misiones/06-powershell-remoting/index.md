# Misión 6: El centro de operaciones remotas

**Duración:** 6–8 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Fabrikam administra servidores uno por uno mediante escritorio remoto. Debes diseñar una
operación PowerShell Remoting que observe varios equipos desde un punto de control,
conserve procedencia y falle de manera visible sin ampliar permisos ni confianza.

## Objetivos observables

- Explicar cliente, destino, transporte, endpoint e identidad.
- Elegir entre `Enter-PSSession`, `Invoke-Command` y `New-PSSession`.
- Ejecutar comandos uno-a-muchos con contexto y límites definidos.
- Transferir valores locales mediante `Using:` sin confundir ámbitos.
- Reconocer objetos deserializados y evitar depender de métodos remotos.
- Diagnosticar DNS, red, listener, autenticación y autorización por capas.

## Recorrido

1. [El mapa de Remoting](microlecciones/01-mapa-remoting.md).
2. [Tres formas de conexión](microlecciones/02-interactivo-implicito-persistente.md).
3. [Uno-a-muchos con Invoke-Command](microlecciones/03-uno-a-muchos.md).
4. [Ámbitos, argumentos y variables](microlecciones/04-variables-remotas.md).
5. [El viaje de los objetos](microlecciones/05-serializacion.md).
6. [Seguridad y diagnóstico por capas](microlecciones/06-seguridad-diagnostico.md).
7. Completa los [laboratorios](laboratorios/lab-01-elegir-conexion.md), resuelve el
   [caso Fabrikam](casos-empresariales/fabrikam-sin-rdp.md) y presenta la
   [evaluación](evaluacion/preguntas.md).

## Evidencia de finalización

- Diagrama de flujo de una operación remota.
- Matriz de decisión de conexiones.
- Plan JSON validado sin contactar destinos.
- Diseño de ejecución por lotes con errores por equipo y cierre de sesiones.

> Usa únicamente hosts de laboratorio autorizados. Habilitar Remoting, cambiar
> TrustedHosts, listeners, firewall o endpoints queda fuera de los laboratorios.
