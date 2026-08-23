# Caso empresarial: Fabrikam y los cuatro informes

Finanzas recibe CSV con coma; la sede europea espera punto y coma. Una API recibe
JSON truncado; dirección ve HTML con porcentajes redondeados; operaciones conserva
CLIXML. Los totales ya no coinciden.

El equipo define un modelo canónico, contrato v1, fecha UTC y unidades explícitas.
Cada salida documenta delimitador, profundidad y pérdida de tipos. Los controles
comparan filas, identificadores y agregados después de reimportar.

## Discusión

1. ¿Cuál es fuente de verdad?
2. ¿Qué formato corresponde a cada consumidor?
3. ¿Dónde aplicar redondeo?
4. ¿Cómo gestionar cambios de esquema?
5. ¿Qué información no debe aparecer en HTML?
