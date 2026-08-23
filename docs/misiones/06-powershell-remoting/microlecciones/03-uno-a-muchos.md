# Microlección 3: Uno-a-muchos con Invoke-Command

**Tiempo estimado:** 5 minutos

## Resultado

Diseñarás una ejecución masiva que conserve procedencia y errores.

## Libreto

**0:00–0:50.** PowerShell puede enviar el mismo bloque a varios equipos. Los resultados
llegan cuando están disponibles, no necesariamente en el orden de la lista.

**0:50–1:45.** Selecciona destinos autorizados desde datos validados. Evita rangos,
comodines o inventarios sin propietario.

**1:45–2:40.** Devuelve objetos pequeños y estructurados. Incluye identidad observada,
hora UTC y datos necesarios; `PSComputerName` ayuda a atribuir cada resultado.

**2:40–3:40.** Un fallo no debe borrar éxitos ni aparentar cumplimiento. Conserva salida
y errores por destino, con correlación para la operación.

**3:40–5:00.** Controla concurrencia y lotes según capacidad del cliente, red y destinos.
“Más paralelo” no equivale a “más administrable”.

```powershell
Invoke-Command -ComputerName 'SRV-LAB-01','SRV-LAB-02' -ScriptBlock {
  [pscustomobject]@{ Host=$env:COMPUTERNAME; CapturedAtUtc=[datetime]::UtcNow }
}
```

**Comprobación:** ¿por qué no debes confiar en el orden de llegada?
