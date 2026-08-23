# Caso empresarial — La noche sin inventario

Northwind descubre versiones obsoletas mediante hojas de cálculo mantenidas manualmente. Los datos llegan tarde, mezclan equipos retirados con activos y no distinguen un servidor conforme de uno que nunca respondió.

La directora de Operaciones solicita un inventario nocturno. Seguridad acepta consultas de solo lectura con identidad administrada; Gestión de Cambios autoriza un piloto de dos servidores. El informe debe mostrar versión de Windows, espacio libre, hora de recolección y estado por equipo.

## Decisiones

- ¿Qué afirmación empresarial puede sostener el informe y cuál no?
- ¿Cómo se representa un equipo inaccesible sin convertir ausencia de datos en conformidad?
- ¿Qué límite de concurrencia protege la plataforma?
- ¿Qué evidencia permite pasar del piloto a la operación?
- ¿Quién puede detener la tarea programada y bajo qué condición?

## Restricciones

No se permiten cambios remotos, secretos en el repositorio, alcance por comodines ni reintentos ilimitados. Los resultados deben tener retención definida y trazabilidad hacia `CHG-1201`.
