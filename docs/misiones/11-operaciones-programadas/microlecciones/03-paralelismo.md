# Microlección 3: Paralelismo con límites

**Tiempo estimado:** 5 minutos

`ForEach-Object -Parallel` usa runspaces en PowerShell 7 y `ThrottleLimit` controla esa
instancia. Diez jobs con límite cinco pueden producir cincuenta trabajos. Mide primero;
para tareas pequeñas la coordinación cuesta más que el trabajo. Protege APIs y destinos.
