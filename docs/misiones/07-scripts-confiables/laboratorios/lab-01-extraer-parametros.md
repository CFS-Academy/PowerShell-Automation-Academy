# Laboratorio 1: Extraer el contrato

## Objetivo

Convertir una consulta rígida en el diseño de un script.

```powershell
Get-ChildItem '/var/log' -File -Recurse |
  Where-Object LastWriteTime -lt (Get-Date).AddDays(-30)
```

1. Identifica ruta, antigüedad, recursión y extensión como decisiones.
2. Define tipo, obligatoriedad, valor predeterminado y validación.
3. Escribe `param()` sin copiar todavía la lógica.
4. Define salida: ruta, bytes, última modificación y edad.
5. Diseña casos para límites, ruta inexistente y extensión inválida.

## Éxito

El contrato puede revisarse sin leer el cuerpo y ningún predeterminado amplía alcance.
