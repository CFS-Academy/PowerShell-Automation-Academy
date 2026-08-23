# Guía del instructor — Operación Aurora

## Propósito

Este cierre evalúa criterio operativo, no memoria sintáctica. El estudiante debe integrar descubrimiento, objetos, CIM, remoting, modularidad, observabilidad, seguridad y automatización por lotes.

## Preparación

- Permita completar los laboratorios con el dossier incluido y datos simulados.
- Para un piloto real, proporcione únicamente equipos de laboratorio autorizados y una identidad sin privilegios administrativos innecesarios.
- No exija conectividad real para aprobar la misión.

## Facilitación

En cada puerta solicite evidencia y una decisión explícita de continuar o detenerse. Pregunte qué ocurriría ante un equipo inaccesible, datos parciales, disco lleno, credencial vencida y ejecución duplicada.

## Rúbrica resumida

| Dimensión | Peso | Evidencia sobresaliente |
|---|---:|---|
| Contrato y alcance | 20 % | Pregunta medible, exclusiones y criterios de aceptación |
| Diseño técnico | 20 % | Separación entre adquisición, transformación, salida y control |
| Seguridad | 20 % | Solo lectura, mínimo privilegio y ausencia de secretos |
| Confiabilidad | 20 % | Errores visibles, reintentos acotados, logs y recuperación |
| Transferencia | 20 % | Runbook ejecutable y defensa basada en evidencia |

## Señales de alerta

Detenga la práctica si el estudiante amplía el alcance sin aprobación, incrusta secretos, desactiva controles para lograr una ejecución verde o confunde reintentar con recuperar.

## Cierre sugerido

Pida una defensa de cinco minutos: problema, arquitectura, riesgo principal, evidencia del piloto y condición que obliga a detener la operación.
