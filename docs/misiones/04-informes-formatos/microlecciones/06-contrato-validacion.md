# Microlección 6: Contrato y validación

**Tiempo estimado:** 3–5 minutos

## Idea central

Un informe es una interfaz: necesita esquema, versión, origen, momento, unidades y
pruebas de ida y vuelta.

## Libreto para microvideo

Define campos obligatorios, tipos internos, representación externa y valores nulos.
Añade `SchemaVersion` y `GeneratedAtUtc`. Exporta, reimporta y valida cantidad,
encabezados, identificadores únicos y rangos. Compara totales con el origen. Guarda
datos y vista por separado. Cierra: un archivo generado no está terminado hasta que
otro proceso pueda confiar en él.

## Comprobación rápida

¿Qué demuestra abrir un archivo? Solo legibilidad visual, no conformidad del contrato.
