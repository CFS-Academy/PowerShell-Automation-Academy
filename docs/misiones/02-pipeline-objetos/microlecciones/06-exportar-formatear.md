# Microlección 6: Exportar sin destruir objetos

**Tiempo estimado:** 3–5 minutos

## Idea central

`Format-Table` y `Format-List` producen instrucciones de presentación. Deben ser el
final para humanos, no una etapa antes de exportar datos.

## Libreto para microvideo

Contrasta `Get-Process | Format-Table | Export-Csv` con seleccionar propiedades y
después exportar. En el primer caso el CSV describe objetos de formato. En el segundo,
registra datos administrativos. Explica `-NoTypeInformation`, codificación, delimitador
y sobrescritura consciente. Importa el CSV y valida filas, encabezados y tipos que se
serializan como texto. Cierra: datos primero, presentación al final.

## Comprobación rápida

¿Dónde colocar `Format-Table`? Al final de una rama destinada a pantalla; nunca antes
de `Export-Csv`.
