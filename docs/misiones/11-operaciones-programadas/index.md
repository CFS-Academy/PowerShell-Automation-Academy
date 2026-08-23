# Misión 11: La torre de operaciones programadas

**Duración:** 6–8 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Una consulta manual debe ejecutarse cada noche sobre 300 equipos. Tu misión es diseñar
lotes medidos, trabajo desacoplado y una programación gobernada que pueda reanudarse,
auditarse y detenerse sin crear tormentas de concurrencia.

## Objetivos

- Elegir ejecución secuencial, job, remota o paralela.
- Administrar ciclo `Start/Wait/Receive/Remove`.
- Calcular concurrencia total y límites.
- Diseñar reintento selectivo e idempotencia.
- Definir identidad, trigger, acción y condiciones de tarea.
- Conservar evidencia y política de retención.

## Recorrido

1. [De repetición a operación masiva](microlecciones/01-operacion-masiva.md).
2. [Ciclo de vida de jobs](microlecciones/02-jobs.md).
3. [Paralelismo con límites](microlecciones/03-paralelismo.md).
4. [Lotes, reintentos e idempotencia](microlecciones/04-lotes-reintentos.md).
5. [Tareas programadas](microlecciones/05-tareas-programadas.md).
6. [Observabilidad y recuperación](microlecciones/06-observabilidad.md).
7. Completa los [laboratorios](laboratorios/lab-01-ciclo-job.md), el
   [caso Fabrikam](casos-empresariales/fabrikam-ventana-nocturna.md) y la
   [evaluación](evaluacion/preguntas.md).
