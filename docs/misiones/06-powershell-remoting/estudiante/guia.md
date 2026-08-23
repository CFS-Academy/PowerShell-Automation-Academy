# Guía del estudiante

## Briefing

Eres operador del centro de control de Fabrikam. Debes sustituir una ronda manual por una
operación remota observable, sin configurar infraestructura ni usar producción.

## Reglas

1. Define propósito, propietario y destinos antes de conectarte.
2. Empieza con comandos de lectura y objetos pequeños.
3. No cambies WinRM, firewall, TrustedHosts ni endpoints.
4. No incluyas credenciales o secretos en código, JSON, capturas o commits.
5. Conserva salida y error por destino.
6. Cierra toda PSSession persistente.

## Entregables

- Mapa de capas y matriz de tipo de conexión.
- Plan validado por `Test-RemotingPlan.ps1`.
- Pseudocódigo con `try/finally` y correlación.
- Comparación de objeto vivo y deserializado.
- Resolución argumentada del caso Fabrikam.

## Rúbrica

| Criterio | Peso |
|---|---:|
| Selección de conexión | 25 % |
| Contrato de salida | 25 % |
| Seguridad e identidad | 25 % |
| Diagnóstico y evidencia | 25 % |
