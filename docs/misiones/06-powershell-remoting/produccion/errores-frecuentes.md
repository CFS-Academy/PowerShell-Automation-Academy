# Errores frecuentes de producción

| Error | Consecuencia | Corrección |
|---|---|---|
| Usar RDP para tareas repetibles | Trabajo manual sin evidencia uniforme | Diseñar comando remoto |
| Confundir autenticación y autorización | Diagnóstico incorrecto | Verificar identidad y endpoint |
| Usar `Enter-PSSession` a escala | Operación serial | Usar `Invoke-Command` |
| Crear PSSession para una consulta | Recursos innecesarios | Usar conexión temporal |
| No cerrar PSSessions | Recursos abandonados | `try/finally` y `Remove-PSSession` |
| Esperar objetos vivos | Métodos ausentes | Proyectar propiedades en destino |
| Formatear remotamente | Datos poco reutilizables | Formatear al final |
| Suponer orden de resultados | Atribución equivocada | Usar `PSComputerName` |
| Interpolar código | Errores e inyección | Bloque fijo y argumentos |
| Usar TrustedHosts `*` | Confianza excesiva | Diseñar autenticación |
| Embebir credenciales | Exposición de secretos | Identidad aprobada |
| Ignorar segundo salto | Acceso denegado | Rediseñar el flujo |
| Paralelismo ilimitado | Saturación | Lotes y límite medido |
| Silenciar errores | Fallo parece cumplimiento | Evidencia por destino |
| Cambiar firewall para probar | Riesgo y pérdida de causa | Diagnóstico por capas |
