# Laboratorio 2 — Probar una sección vertical

## Objetivo

Demostrar el flujo completo con una entrada pequeña antes del piloto remoto.

## Procedimiento

1. Usa dos objetos locales que representen sistema operativo y capacidad de disco.
2. Normaliza sus propiedades en un único objeto por servidor.
3. Añade `CollectedAt`, `ComputerName`, `Status` y `ErrorMessage`.
4. Exporta el mismo resultado a CSV para consumo humano y JSONL para procesamiento.
5. Simula un servidor fallido: conserva una fila con `Status = 'Failed'` en lugar de ocultarlo.
6. Repite la ejecución y verifica que los nombres de columna y tipos esperados no cambian.

## Criterios de aceptación

- La salida responde la pregunta empresarial.
- Un fallo parcial permanece visible.
- Adquisición, transformación y exportación pueden probarse por separado.
- La prueba no abre sesiones remotas ni modifica equipos.

## Reto

Escribe una aserción que falle si `FreeSpaceGB` es negativo o si falta `ComputerName`.
