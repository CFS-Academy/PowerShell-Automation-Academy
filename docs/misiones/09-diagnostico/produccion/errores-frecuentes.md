# Errores frecuentes de producción

| Error | Corrección |
|---|---|
| `catch` sin Stop | `-ErrorAction Stop` |
| `catch {}` | Registrar y decidir |
| Reemplazar excepción por texto | Conservar ErrorRecord |
| Preferencia global | Alcance por comando |
| Mezclar salida y logs | Artefactos separados |
| Sin correlación | ID por ejecución |
| Secretos en logs | Sanitizar |
| Transcript como telemetría | Eventos estructurados |
| Breakpoints abandonados | Eliminarlos |
| Fallo parcial como éxito | Resumen y política |
