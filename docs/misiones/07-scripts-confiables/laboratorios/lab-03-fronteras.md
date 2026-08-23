# Laboratorio 3: Probar las fronteras

## Objetivo

Demostrar que entradas inválidas fallan antes del recorrido.

1. Ejecuta con `-OlderThanDays 0` y `366`.
2. Usa una ruta inexistente.
3. Usa `-Extension txt` sin punto.
4. Ejecuta una ruta válida con `-OlderThanDays 1`.
5. Registra tipo de error, parámetro y mensaje.

## Éxito

Las entradas inválidas son rechazadas por enlace de parámetros. La válida emite objetos
o una colección vacía, ambas respuestas automatizables.
