# Guía del instructor

## Intención

Esta misión cierra la etapa de scripts antes de funciones y módulos. Evalúe la interfaz
observable, no la cantidad de construcciones.

## Facilitación

- Entregue un comando con ruta y umbral fijos; haga que el grupo extraiga cambios.
- Compare validación de enlace con errores tras procesar cien elementos.
- Ejecute `Get-Help` para evaluar como otro operador.
- Capture salida en una variable para detectar texto accidental.
- Ejecute dos veces y compare resultados.

## Aprobación

El script usa `CmdletBinding`, parámetros con nombre, validación temprana, ayuda y objetos.
No escribe estado, no usa ámbito global y controla recursión, antigüedad y extensión sin
editar el archivo.
