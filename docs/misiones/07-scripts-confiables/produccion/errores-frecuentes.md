# Errores frecuentes de producción

| Error | Consecuencia | Corrección |
|---|---|---|
| Copiar historial a `.ps1` | Procedimiento rígido | Diseñar contrato |
| Ruta fija | Reutilización peligrosa | Parámetro obligatorio |
| Predeterminado amplio | Impacto accidental | Valor conservador |
| Booleano en vez de switch | Interfaz torpe | Usar `[switch]` |
| Validar tarde | Trabajo parcial | Atributos de validación |
| Validación con efectos | Enlace impredecible | Validación sin cambios |
| Posición implícita | Llamadas ambiguas | Nombres explícitos |
| `Write-Host` para datos | Pipeline roto | Emitir objetos |
| Formatear dentro | Pérdida de estructura | Formatear al consumir |
| Ámbito global | Estado residual | Alcance de script |
| Dot sourcing rutinario | Sesión contaminada | Ejecutar por ruta |
| Ocultar errores | Falso éxito | Preservar contexto |
| Ayuda desactualizada | Contrato engañoso | Verificar con `Get-Help` |
| Sin fronteras | Fallos tardíos | Probar límites |
| Mezclar lectura y cambio | Difícil aprobar | Separar herramientas |
