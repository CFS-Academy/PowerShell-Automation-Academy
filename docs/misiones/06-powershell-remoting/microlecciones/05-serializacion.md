# Microlección 5: El viaje de los objetos

**Tiempo estimado:** 4 minutos

## Resultado

Reconocerás un objeto deserializado y diseñarás resultados transportables.

## Libreto

**0:00–0:50.** Los objetos .NET vivos no cruzan la red. PowerShell los serializa a una
representación y reconstruye una captura en el cliente.

**0:50–1:40.** La captura conserva propiedades útiles, pero normalmente pierde métodos.
Su tipo suele incluir el prefijo `Deserialized.`.

**1:40–2:30.** Ejecuta métodos y cálculos dependientes del objeto vivo en el destino.
Devuelve un `[pscustomobject]` pequeño con valores estables y unidades explícitas.

**2:30–3:20.** La profundidad y el formato pueden cambiar la fidelidad. Formatea para
humanos al final, en el cliente, no dentro del bloque remoto.

**3:20–4:00.** Inspecciona con `Get-Member` y prueba el contrato. Remoting transmite
evidencia, no teletransporta objetos vivos.

**Comprobación:** ¿por qué un método disponible en el destino desaparece localmente?
