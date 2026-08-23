# Misión 3: Más allá del sistema de archivos

**Duración:** 4–6 horas
**Nivel:** Intermedio
**Última revisión:** 2026-08-23

## Escenario

Adventure Works mantiene procedimientos distintos para archivos, variables,
certificados y registro. Tu misión es usar proveedores y PSDrives como un lenguaje
administrativo común, reconociendo sus límites antes de consultar o cambiar datos.

## Objetivos observables

- Diferenciar proveedor, unidad, ubicación, elemento y propiedad.
- Descubrir capacidades y parámetros dinámicos de cada proveedor.
- Navegar con rutas calificadas y relativas sin depender de la ubicación actual.
- Construir y validar rutas portables.
- Usar comodines conscientemente y elegir `-LiteralPath` cuando corresponda.
- Inventariar almacenes de solo lectura sin asumir equivalencia entre proveedores.

## Recorrido

1. [Una interfaz para muchos almacenes](microlecciones/01-modelo-proveedor.md).
2. [PSDrives y capacidades](microlecciones/02-psdrives-capacidades.md).
3. [Ubicaciones y rutas](microlecciones/03-ubicaciones-rutas.md).
4. [Elementos y propiedades](microlecciones/04-elementos-propiedades.md).
5. [Comodines y rutas literales](microlecciones/05-comodines-literalpath.md).
6. [Rutas seguras y portables](microlecciones/06-rutas-seguras.md).
7. Continúa con los [laboratorios](laboratorios/lab-01-cartografiar-proveedores.md),
   el [caso](casos-empresariales/adventure-works-almacenes.md) y la
   [evaluación](evaluacion/preguntas.md).

## Evidencia de finalización

- Mapa de proveedores, unidades, tipos y capacidades.
- Recorrido reproducible sin cambios de estado.
- Matriz Path/LiteralPath con casos límite.
- Inventario de rutas validado mediante script.
