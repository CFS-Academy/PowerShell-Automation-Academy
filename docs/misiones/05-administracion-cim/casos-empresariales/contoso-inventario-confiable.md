# Caso empresarial: Contoso necesita un inventario confiable

## Situación

Un script nocturno consulta 600 servidores con `Get-WmiObject`, solicita todas las
propiedades y silencia errores. El CSV no incluye hora ni origen. Seguridad bloquea DCOM
entre segmentos y Operaciones no sabe si una fila ausente significa “sin datos” o “falló”.

## Desafío

Diseña la evolución hacia CIM sin prometer que cambiar el nombre del cmdlet resuelve red,
identidad o compatibilidad. Debes entregar:

- clases y propiedades mínimas para SO, BIOS y discos;
- lotes y sesiones reutilizables con cierre garantizado;
- filtro en origen para discos fijos;
- salida de datos separada de errores por destino;
- piloto, criterio de éxito y ruta de reversión.

## Restricciones

No se permiten credenciales en código, métodos CIM ni cambios de firewall durante el
piloto. Sólo diez servidores autorizados y una ventana de lectura.

## Decisión esperada

Proponer descubrimiento y prueba local, piloto segmentado, registro UTC por consulta,
sesiones con `try/finally`, errores conservados y comparación contra el inventario previo.
La migración se aprueba por evidencia de cobertura y exactitud, no sólo porque el script
termine sin lanzar una excepción global.
