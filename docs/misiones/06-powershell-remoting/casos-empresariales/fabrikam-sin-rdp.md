# Caso empresarial: Fabrikam abandona la ronda de RDP

## Situación

Ocho administradores entran por RDP a 180 servidores para verificar versión, tiempo de
actividad y servicio WinRM. Una hoja compartida mezcla resultados sin hora. La propuesta
inicial agrega `*` a TrustedHosts, usa una cuenta de dominio en texto y ejecuta 180
conexiones simultáneas.

## Desafío

Diseña un piloto para diez servidores que incluya:

- arquitectura de identidad, transporte y endpoint;
- bloque remoto de lectura con objeto mínimo;
- lotes y concurrencia conservadora;
- resultados y errores correlacionados por equipo;
- criterio de éxito, pausa y reversión;
- tratamiento separado de la configuración de infraestructura.

## Restricciones

No se cambia TrustedHosts, firewall, listeners ni endpoints durante la ejecución. No hay
credenciales embebidas ni segundo salto. La identidad y los hosts llegan aprobados.

## Decisión esperada

Usar nombres DNS y autenticación administrada por el entorno, `Invoke-Command` temporal
para una consulta independiente, concurrencia limitada, salida estructurada con UTC y
`PSComputerName`, y errores por destino. Los fallos de preparación regresan al equipo de
plataforma; no se resuelven debilitando controles desde el script.
