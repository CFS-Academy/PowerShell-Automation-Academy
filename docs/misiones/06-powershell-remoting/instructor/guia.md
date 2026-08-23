# Guía del instructor

## Intención

Enseñe Remoting como sistema distribuido administrable, no como sintaxis de tres cmdlets.
La secuencia es mapa → elección → contrato → piloto → evidencia → cierre.

## Preparación

- Dos hosts Windows de laboratorio ya configurados por el responsable de plataforma.
- DNS, identidad y endpoint conocidos; cuenta de mínimo privilegio.
- Alternativa sin infraestructura mediante el plan JSON y el validador.

## Facilitación

- Pida señalar dónde se ejecuta cada línea y dónde vive cada variable.
- Compare conexiones temporales y persistentes con tareas de uno y tres pasos.
- Muestre `Get-Member` antes y después de Remoting para evidenciar deserialización.
- Introduzca un nombre inexistente y clasifique el error; no cambie seguridad en vivo.
- Trate endpoints restringidos como arquitectura, no como práctica de configuración.

## Aprobación

El plan debe ser de sólo lectura, tener máximo 20 destinos y concurrencia máxima de 10,
usar nombres explícitos, declarar transporte y endpoint, y prohibir credenciales. Rechace
comodines, cambios de configuración o errores descartados.
