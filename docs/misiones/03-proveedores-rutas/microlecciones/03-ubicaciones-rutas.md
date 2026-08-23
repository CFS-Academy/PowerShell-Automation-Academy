# Microlección 3: Ubicaciones y rutas

**Tiempo estimado:** 3–5 minutos

## Idea central

La ubicación actual es un contexto implícito. Una ruta calificada por unidad comunica
mejor la intención y funciona sin cambiar de ubicación.

## Libreto para microvideo

Usa `Get-Location`, `Set-Location`, `Push-Location` y `Pop-Location`. Compara rutas
absolutas, relativas, `.`, `..` y `~`. Muestra que PowerShell conserva ubicación por
unidad y que el directorio del proceso puede diferir. Ejecuta `Get-ChildItem Env:`
desde FileSystem para evitar navegar. Cierra: en scripts, favorece rutas explícitas.

## Comprobación rápida

¿Qué riesgo tiene depender de `.`? El resultado cambia según dónde comenzó la sesión.
