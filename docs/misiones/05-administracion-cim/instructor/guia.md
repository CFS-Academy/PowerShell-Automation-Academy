# Guía del instructor

## Intención pedagógica

La misión enseña administración basada en contratos, no un catálogo de clases. Insista
en la secuencia pregunta → descubrimiento → consulta local → filtro → escala → evidencia.

## Preparación

- Un host Windows por estudiante y, opcionalmente, dos destinos de laboratorio con WinRM.
- Cuenta sin permisos innecesarios y nombres DNS resolubles.
- Copia local del repositorio. No solicite credenciales reales ni datos de producción.

## Facilitación

- Después de la lección 2, pida clasificar términos con un ejemplo cotidiano.
- En la lección 4, compare volumen recibido; no prometa que todos los proveedores optimizan igual.
- En la lección 5, provoque un destino inexistente para practicar errores por equipo.
- Mantenga `Invoke-CimMethod` como demostración de ayuda y metadatos, nunca ejecución.

## Criterios de aprobación

El plan debe declarar `ReadOnly: true`, propiedades explícitas y propósito. La consulta
real debe usar un equipo autorizado, conservar procedencia y cerrar sesiones incluso si
falla. Rechace entregables con credenciales, `SELECT *` persistente o métodos invocados.

## Adaptación sin Windows

Use `laboratorios/datos/plan-cim.json` y el validador. Evalúe diseño, contratos y riesgo;
reserve la ejecución de `CimCmdlets` para una sesión posterior en Windows.
