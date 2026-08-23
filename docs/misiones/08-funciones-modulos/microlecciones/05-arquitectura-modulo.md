# Microlección 5: Arquitectura del módulo

**Tiempo estimado:** 4 minutos

## Libreto

**0:00–0:50.** Un `.psm1` crea un ámbito de módulo. Sus funciones pueden colaborar sin
publicar variables o helpers en la sesión del consumidor.

**0:50–1:40.** La superficie pública es un contrato. Exporta sólo comandos soportados y
mantén helpers privados para poder cambiarlos sin romper usuarios.

**1:40–2:30.** `$PSScriptRoot` permite resolver archivos relativos al módulo, no al
directorio actual del usuario.

**2:30–3:15.** `Import-Module -Force` ayuda durante desarrollo; no es estrategia de
versionado en producción.

**3:15–4:00.** Prueba una sesión limpia: importa, enumera comandos, ejecuta y elimina.

**Comprobación:** ¿por qué un helper privado reduce acoplamiento?
