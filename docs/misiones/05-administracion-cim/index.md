# Misión 5: El observatorio CIM

**Duración:** 5–7 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Contoso no tiene un inventario confiable de sus servidores Windows. Tu equipo debe
construir consultas repetibles que obtengan evidencia de sistema operativo, BIOS,
memoria y discos sin transferir datos innecesarios ni modificar los equipos.

## Objetivos observables

- Explicar la relación entre CIM, WMI, proveedores, espacios de nombres y clases.
- Descubrir clases, propiedades y métodos antes de redactar una consulta.
- Distinguir clase, instancia y objeto CIM devuelto por PowerShell.
- Aplicar propiedades y filtros en el origen.
- Crear, reutilizar y retirar sesiones CIM.
- Separar consultas de observación de operaciones que cambian estado.

## Recorrido

1. [Del legado WMI al modelo CIM](microlecciones/01-wmi-cim.md).
2. [El mapa: espacios, clases e instancias](microlecciones/02-modelo-cim.md).
3. [Descubrir antes de consultar](microlecciones/03-descubrimiento.md).
4. [Consultar con intención](microlecciones/04-consultas-filtros.md).
5. [Sesiones para administrar a escala](microlecciones/05-sesiones.md).
6. [Métodos, riesgo y evidencia](microlecciones/06-metodos-seguridad.md).
7. Realiza los [laboratorios](laboratorios/lab-01-descubrir-modelo.md), resuelve el
   [caso Contoso](casos-empresariales/contoso-inventario-confiable.md) y completa la
   [evaluación](evaluacion/preguntas.md).

## Evidencia de finalización

- Ficha de descubrimiento de una clase CIM.
- Consulta local filtrada y proyección mínima.
- Plan multiequipo validado antes de ejecutarse.
- Registro de supuestos, errores y cierre de sesiones.

> Los cmdlets del módulo `CimCmdlets` requieren Windows. Usa equipos de laboratorio
> autorizados; los planes simulados permiten practicar el diseño en otras plataformas.
