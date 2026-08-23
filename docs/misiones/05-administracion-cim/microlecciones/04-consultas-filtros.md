# Microlección 4: Consultar con intención

**Tiempo estimado:** 5 minutos

## Resultado

Reducirás datos en el origen con `-Property` y `-Filter`.

## Libreto

**0:00–0:50.** `Get-CimInstance` obtiene instancias. Sin alcance puede traer más objetos y propiedades de los necesarios.

**0:50–1:50.** `-Property` expresa el contrato de salida. `-Filter` usa sintaxis WQL y pide al proveedor descartar instancias antes de enviarlas.

**1:50–2:50.** `Where-Object` filtra después de recibir datos. Es útil para lógica no soportada en origen, pero no reemplaza un filtro servidor a escala.

**2:50–3:50.** Comienza local, valida cardinalidad y tipos, y después escala. Evita `SELECT *` en consultas operativas persistentes.

**3:50–5:00.** Conserva equipo, hora, clase, filtro y error. Un CSV sin procedencia no es evidencia administrable.

```powershell
Get-CimInstance Win32_LogicalDisk -Property DeviceID,DriveType,Size,FreeSpace -Filter 'DriveType = 3'
```

**Comprobación:** ¿dónde se filtra con `-Filter` y dónde con `Where-Object`?
