# Misión 9: La sala de diagnóstico

**Duración:** 6–8 horas  
**Nivel:** Intermedio  
**Última revisión:** 2026-08-23

## Escenario

Una tarea nocturna termina “correctamente”, pero omite tres rutas y nadie puede explicar
por qué. Debes convertir fallos en evidencia: clasificar, capturar, contextualizar,
depurar y registrar sin ocultar resultados válidos.

## Objetivos

- Distinguir errores terminantes y no terminantes.
- Usar `-ErrorAction Stop` con `try/catch/finally`.
- Preservar `ErrorRecord` y relanzar con contexto.
- Depurar con breakpoints, pila y streams.
- Separar salida, diagnóstico y registro.
- Producir eventos JSON Lines con correlación.

## Recorrido

1. [Anatomía del error](microlecciones/01-anatomia-error.md).
2. [Try, catch y finally](microlecciones/02-try-catch-finally.md).
3. [Contexto sin ocultamiento](microlecciones/03-contexto-relanzamiento.md).
4. [Depuración controlada](microlecciones/04-depurador.md).
5. [Streams y transcripción](microlecciones/05-streams-transcripcion.md).
6. [Registro estructurado](microlecciones/06-registro-estructurado.md).
7. Completa los [laboratorios](laboratorios/lab-01-clasificar.md), el
   [caso Contoso](casos-empresariales/contoso-exito-falso.md) y la
   [evaluación](evaluacion/preguntas.md).
