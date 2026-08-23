# Microlección 2: Ciclo de vida de jobs

**Tiempo estimado:** 5 minutos

`Start-Job` ejecuta en otra sesión. Inspecciona estado, espera, recibe salida con
`Receive-Job` y elimina el objeto. Recibir sin `-Keep` consume datos disponibles. Un job
no persiste mágicamente si muere el proceso padre. **Comprobación:** ¿qué se pierde si
eliminas antes de recibir?
