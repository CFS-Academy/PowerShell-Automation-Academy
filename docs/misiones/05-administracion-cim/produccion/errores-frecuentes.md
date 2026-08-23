# Errores frecuentes de producción

| Error | Consecuencia | Corrección |
|---|---|---|
| Confundir CIM con WMI | Arquitectura y migración mal explicadas | Separar estándar, implementación y cmdlets |
| Usar `Get-WmiObject` en código nuevo | Dependencia heredada y sin PowerShell 7 | Preferir cmdlets CIM y probar compatibilidad |
| Consultar sin descubrir | Propiedades inexistentes o clase incorrecta | Inspeccionar con `Get-CimClass` |
| Pedir todas las propiedades | Mayor transferencia y contrato ambiguo | Declarar `-Property` |
| Filtrar siempre con `Where-Object` | Datos innecesarios cruzan la red | Usar `-Filter` cuando el proveedor lo admita |
| Asumir una instancia | Se pierden discos, adaptadores o servicios | Medir y validar cardinalidad |
| Tratar `CimSession` como `PSSession` | Diagnóstico remoto equivocado | Entender ejecución local y proveedor remoto |
| Crear una sesión por consulta | Sobrecarga y manejo caótico | Reutilizar por lote y cerrar en `finally` |
| Embebir credenciales | Exposición de secretos | Usar identidad y almacén aprobados |
| Silenciar errores | Ausencia de datos parece cumplimiento | Registrar estado y excepción por destino |
| Invocar un método “para probar” | Cambio o interrupción no autorizada | Separar lectura y cambio; exigir aprobación |
| Suponer que existe `-WhatIf` | Falsa sensación de simulación | Consultar ayuda y diseñar controles propios |
| Ejecutar CIM en plataforma no compatible | Fallo del módulo | Ejecutar cmdlets en Windows; simular el diseño |
| Exportar sin procedencia | Evidencia no auditable | Añadir equipo, UTC, clase, filtro y versión |
