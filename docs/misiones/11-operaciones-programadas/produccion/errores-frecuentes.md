# Errores frecuentes de producción

| Error | Corrección |
|---|---|
| Paralelizar sin línea base | Medir secuencial |
| Job por elemento | Lotes y pool |
| Contar sólo un throttle | Calcular agregado |
| No recibir salida | Ciclo completo |
| Eliminar antes de recibir | Recibir y limpiar |
| Reintentar acceso denegado | Clasificar permanente |
| Reintento sin límite | Máximo y espera |
| Sin idempotencia | Checkpoint y clave |
| Ruta relativa programada | Ruta absoluta |
| Cuenta compartida | Identidad no interactiva |
| Sin timeout | Límite y cancelación |
| Registrar tarea durante prueba | Validar definición |
| Sin retención | Política de evidencia |
| Ausencia igual a éxito | Estado desconocido |
