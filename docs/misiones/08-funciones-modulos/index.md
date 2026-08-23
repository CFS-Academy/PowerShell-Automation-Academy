# Misión 8: El arsenal modular

**Duración:** 6–8 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Tres equipos copiaron versiones diferentes del mismo script. Debes convertir su contrato
en una función avanzada, empaquetarla, controlar lo que se exporta y demostrar que el
módulo puede importarse sin contaminar la sesión.

## Objetivos observables

- Nombrar funciones con verbo aprobado y sustantivo singular.
- Procesar entrada de pipeline mediante `begin/process/end`.
- Diseñar conjuntos de parámetros no ambiguos.
- Aplicar `ShouldProcess` a operaciones que cambian estado.
- Separar miembros públicos y privados.
- Crear, probar y versionar un manifiesto.

## Recorrido

1. [De script a función avanzada](microlecciones/01-funcion-avanzada.md).
2. [Pipeline y bloques de procesamiento](microlecciones/02-begin-process-end.md).
3. [Conjuntos de parámetros](microlecciones/03-conjuntos-parametros.md).
4. [ShouldProcess y cambios seguros](microlecciones/04-shouldprocess.md).
5. [Arquitectura del módulo](microlecciones/05-arquitectura-modulo.md).
6. [Manifiesto, exportación y versión](microlecciones/06-manifiesto-version.md).
7. Realiza los [laboratorios](laboratorios/lab-01-importar-inspeccionar.md), resuelve el
   [caso Fabrikam](casos-empresariales/fabrikam-copias-divergentes.md) y presenta la
   [evaluación](evaluacion/preguntas.md).

## Evidencia

- Función invocable por nombre y pipeline.
- Helper privado no visible al consumidor.
- Manifiesto válido con exportación explícita.
- Pruebas de contrato, importación y aislamiento.
