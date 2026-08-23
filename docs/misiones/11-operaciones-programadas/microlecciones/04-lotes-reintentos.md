# Microlección 4: Lotes, reintentos e idempotencia

**Tiempo estimado:** 5 minutos

Divide inventario determinista, asigna correlación y registra intento. Reintenta sólo
fallos transitorios con límite y espera; permisos o entrada inválida no mejoran repitiendo.
La idempotencia evita duplicar efectos después de un timeout incierto.
