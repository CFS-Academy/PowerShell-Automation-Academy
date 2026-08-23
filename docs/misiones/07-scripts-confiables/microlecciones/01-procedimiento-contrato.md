# Microlección 1: Del procedimiento al contrato

**Tiempo estimado:** 4 minutos

## Resultado

Separarás datos variables, lógica estable, efectos y resultados.

## Libreto

**0:00–0:45.** Guardar el historial en `.ps1` no crea una herramienta. Primero confirma
que el procedimiento manual funciona y entiende cada paso.

**0:45–1:35.** Marca qué cambia entre ejecuciones: rutas, filtros, destinos y formatos.
Esos valores son candidatos a parámetros, no constantes escondidas.

**1:35–2:25.** Define precondiciones, efectos permitidos, objeto de salida y errores.
Un contrato observable es más importante que el orden accidental de las líneas.

**2:25–3:15.** Conserva lectura, transformación y escritura en secciones distinguibles.
Así puedes probar la mayor parte sin tocar el sistema.

**3:15–4:00.** Nombra el script con verbo aprobado y sustantivo singular. El nombre debe
decir qué entrega o qué operación realiza.

**Comprobación:** ¿qué datos del procedimiento deben convertirse en parámetros?
