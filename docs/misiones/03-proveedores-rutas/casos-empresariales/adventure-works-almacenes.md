# Caso empresarial: Adventure Works y los cuatro mapas

Un runbook mezcla rutas de archivos, variables, certificados y registro como si todos
fueran discos. Falla en PowerShell 7 sobre Linux y confunde valores del registro con
subclaves.

El equipo debe inventariar proveedores disponibles, calificar rutas, separar elementos
de propiedades, marcar pasos exclusivos de Windows y reemplazar concatenaciones por
`Join-Path`. Las rutas recibidas del inventario se tratan literalmente.

## Discusión

1. ¿Qué abstracción es útil y dónde termina?
2. ¿Qué pasos requieren Windows?
3. ¿Cómo evitar depender de ubicación?
4. ¿Cuándo es peligroso un comodín?
5. ¿Qué evidencia demuestra que el runbook es portable?
