# Microlección 5: JSON, CLIXML y HTML

**Tiempo estimado:** 3–5 minutos

## Idea central

JSON sirve para intercambio jerárquico, CLIXML preserva más metadatos de PowerShell y
HTML entrega una presentación estática; ninguno es universal.

## Libreto para microvideo

Serializa el mismo modelo. En JSON aumenta `-Depth` conscientemente y vuelve a
convertir para revisar estructura. Con CLIXML explica rehidratación/deserialización y
evita presentarlo como formato interoperable general. Con `ConvertTo-Html` agrega
título y fragmento CSS simple, sin insertar datos no confiables como código. Cierra
eligiendo por consumidor, estructura y fidelidad.

## Comprobación rápida

¿Qué riesgo tiene una profundidad JSON insuficiente? Objetos anidados pueden quedar
recortados o representados de forma incompleta.
