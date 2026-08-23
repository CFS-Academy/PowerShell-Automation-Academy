# Microlección 3: Validar en la frontera

**Tiempo estimado:** 5 minutos

## Resultado

Rechazarás entradas inválidas antes de comenzar el trabajo.

## Libreto

**0:00–0:45.** Fallar pronto evita resultados parciales. La validación de parámetros se
ejecuta durante el enlace, antes del cuerpo principal.

**0:45–1:40.** `ValidateSet` limita opciones conocidas; `ValidateRange` limita números;
`ValidatePattern` comprueba forma y `ValidateScript` puede comprobar condiciones.

**1:40–2:35.** No conviertas `ValidateScript` en una operación costosa o con efectos.
Valida forma y precondiciones; realiza el trabajo en el cuerpo.

**2:35–3:30.** Distingue entrada inválida de fallo operativo. Una ruta inexistente es
contrato; perder acceso durante lectura es error de ejecución.

**3:30–4:20.** El mensaje debe nombrar valor, regla y corrección. “Algo salió mal” no
permite actuar.

**4:20–5:00.** Prueba fronteras: mínimo, máximo, vacío, tipo incorrecto y recurso ausente.

**Comprobación:** ¿qué validación usarías para formato, rango y conjunto cerrado?
