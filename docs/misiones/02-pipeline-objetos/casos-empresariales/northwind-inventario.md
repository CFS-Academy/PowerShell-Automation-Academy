# Caso empresarial: Northwind y el inventario interminable

Northwind recibe 18 000 filas sin prioridad. Operaciones necesita servidores de
producción con CPU alta, distribución por estado y archivo reproducible.

El equipo debe conservar los objetos, convertir campos numéricos importados, filtrar
producción, ordenar por CPU, medir el conjunto y seleccionar solo el contrato final.
La vista de consola se usa para revisión humana; el CSV nace directamente de objetos.

## Preguntas

1. ¿Qué filtro debería ejecutarse más cerca del origen?
2. ¿Qué propiedad necesita conversión y por qué?
3. ¿Qué ocurre si se formatea antes de exportar?
4. ¿Cómo demostrarías que el reporte contiene el universo correcto?
5. ¿Qué metadatos añadirías para auditarlo?
