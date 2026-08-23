# Microlección 4: CSV, cultura y tipos

**Tiempo estimado:** 3–5 minutos

## Idea central

CSV representa filas planas y al reimportar entrega texto. Delimitador, codificación
y cultura forman parte del contrato.

## Libreto para microvideo

Exporta un modelo plano con encabezados estables. Reimporta y examina tipos. Compara
coma fija con `-UseCulture`; advierte que el consumidor debe conocer el delimitador.
Usa ISO 8601 para fechas y números invariantes cuando el archivo cruza regiones.
Explica `-NoClobber` y sobrescritura explícita. Cierra validando encabezados, filas y
valores, no solo apertura en Excel.

## Comprobación rápida

¿CSV conserva DateTime? No: debe reconstruirse o interpretarse desde texto.
