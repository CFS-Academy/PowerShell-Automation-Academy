# Misión 7: La forja de scripts confiables

**Duración:** 6–8 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Contoso heredó un archivo de comandos con rutas fijas, variables globales y mensajes que
nadie puede automatizar. Tu misión es convertir el procedimiento en una herramienta
predecible que valide entradas, devuelva objetos y explique su propio uso.

## Objetivos observables

- Transformar una secuencia comprobada en un archivo `.ps1`.
- Diseñar un bloque `param()` con tipos, obligatoriedad y valores seguros.
- Aplicar atributos de validación y mensajes accionables.
- Usar `[CmdletBinding()]`, parámetros comunes y splatting.
- Documentar con ayuda basada en comentarios y ejemplos reproducibles.
- Controlar alcance, salida, efectos y códigos de terminación.

## Recorrido

1. [Del procedimiento al contrato](microlecciones/01-procedimiento-contrato.md).
2. [Parámetros, tipos y valores predeterminados](microlecciones/02-parametros-tipos.md).
3. [Validar en la frontera](microlecciones/03-validacion.md).
4. [Comportarse como un cmdlet](microlecciones/04-cmdletbinding-splatting.md).
5. [Ayuda, alcance y requisitos](microlecciones/05-ayuda-alcance.md).
6. [Salida, efectos e idempotencia](microlecciones/06-salida-idempotencia.md).
7. Completa los [laboratorios](laboratorios/lab-01-extraer-parametros.md), el
   [caso Contoso](casos-empresariales/contoso-script-huerfano.md) y la
   [evaluación](evaluacion/preguntas.md).

## Evidencia

- Contrato de parámetros.
- Script con ayuda consultable y validación temprana.
- Pruebas positiva y negativas.
- Resultado compuesto por objetos, sin contaminación de presentación.
