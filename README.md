# PowerShell Automation Academy

Biblioteca educativa de CFS Academy para aprender administración y automatización
con PowerShell. Está alineada con las capacidades de AZ-040, pero se organiza por
misiones profesionales que seguirán siendo útiles cuando cambie el curso oficial.

## Principio rector

PowerShell es, ante todo, una plataforma de administración. La automatización aparece
cuando una tarea administrativa comprendida se convierte en una operación repetible,
observable y segura.

## Ruta

1. [El despertar de la consola](docs/misiones/01-despertar-consola/index.md):
   historia, anatomía de los cmdlets y descubrimiento con `Get-Help`,
   `Get-Command` y `Get-Member`.
2. [El poder del pipeline](docs/misiones/02-pipeline-objetos/index.md):
   transformar objetos administrativos mediante filtrado, selección, orden,
   medición y exportación verificable.
3. [Más allá del sistema de archivos](docs/misiones/03-proveedores-rutas/index.md):
   administrar almacenes mediante proveedores, PSDrives y rutas seguras sin perder
   de vista capacidades ni diferencias de plataforma.
4. [La fábrica de informes](docs/misiones/04-informes-formatos/index.md):
   crear modelos canónicos y entregarlos como vistas, CSV, JSON, CLIXML o HTML con
   cultura, tipos, unidades y validación explícitos.
5. [El observatorio CIM](docs/misiones/05-administracion-cim/index.md):
   descubrir el modelo de administración de Windows, consultar inventario con filtros
   eficientes y reutilizar sesiones sin convertir observación en cambio accidental.
6. [El centro de operaciones remotas](docs/misiones/06-powershell-remoting/index.md):
   ejecutar administración uno-a-uno y uno-a-muchos con conexiones, sesiones,
   serialización, identidad y evidencia explícitas.
7. [La forja de scripts confiables](docs/misiones/07-scripts-confiables/index.md):
   convertir procedimientos en comandos reutilizables con parámetros, validación,
   ayuda, alcance controlado y resultados verificables.
8. [El arsenal modular](docs/misiones/08-funciones-modulos/index.md):
   crear funciones avanzadas componibles y empaquetarlas en módulos con una
   superficie pública explícita y versionada.
9. [La sala de diagnóstico](docs/misiones/09-diagnostico/index.md):
   clasificar errores, depurar con intención y producir evidencia estructurada.
10. [La bóveda de ejecución segura](docs/misiones/10-ejecucion-segura/index.md):
    administrar identidad, confianza, privilegio y autorización sin secretos embebidos.
11. [La torre de operaciones programadas](docs/misiones/11-operaciones-programadas/index.md):
    gobernar lotes, jobs, concurrencia y tareas programadas con evidencia por ejecución.
12. [Operación Aurora](docs/misiones/12-operacion-aurora/index.md):
    proyecto final para diseñar, pilotar y defender una operación administrativa completa.

## Uso responsable

Ejecuta los laboratorios en un entorno aislado. Lee la ayuda, comienza con comandos
de consulta y usa `-WhatIf` cuando esté disponible antes de modificar sistemas.
