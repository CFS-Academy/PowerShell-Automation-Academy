# Laboratorio 1: Cartografiar una clase

## Objetivo

Descubrir el contrato de `Win32_OperatingSystem` sin obtener aún sus instancias.

## Procedimiento

1. Confirma Windows y la presencia del módulo: `Get-Module CimCmdlets -ListAvailable`.
2. Busca clases con `Get-CimClass -ClassName '*OperatingSystem*'`.
3. Obtén `Win32_OperatingSystem` y examina `CimClassProperties`.
4. Registra `Caption`, `Version`, `LastBootUpTime` y las propiedades marcadas como clave.
5. Examina los nombres de métodos, pero no invoques ninguno.

## Evidencia

Entrega una tabla con pregunta, espacio, clase, propiedad, tipo y cardinalidad esperada.

## Criterio de éxito

La ficha diferencia metadatos de clase e instancias y no causa cambios.
