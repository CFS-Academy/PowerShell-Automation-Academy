# Microlección 6: Seguridad y diagnóstico por capas

**Tiempo estimado:** 5 minutos

## Resultado

Diagnosticarás fallos sin aplicar cambios amplios de confianza o seguridad.

## Libreto

**0:00–0:50.** Comprueba primero resolución de nombre y conectividad. Después listener,
servicio, autenticación, endpoint y autorización, en ese orden.

**0:50–1:45.** `Test-WSMan` prueba WS-Management, pero no demuestra que el usuario pueda
ejecutar comandos en un endpoint concreto.

**1:45–2:40.** No agregues `*` a TrustedHosts para “hacer que funcione”. En dominios,
Kerberos y nombres correctos reducen confianza manual; otros escenarios exigen diseño
explícito de certificados o SSH.

**2:40–3:35.** El segundo salto ocurre cuando el destino intenta acceder a otro recurso
con tu identidad. No delegues credenciales como arreglo improvisado.

**3:35–4:25.** Los endpoints restringidos permiten mínimo privilegio. Cambiarlos es una
operación administrativa separada, con control de cambios.

**4:25–5:00.** Registra capa, prueba, resultado y siguiente hipótesis. Nunca desactives
firewall, cifrado o validación globalmente para ocultar la causa.

**Comprobación:** ¿por qué una conexión autenticada aún puede recibir acceso denegado?
