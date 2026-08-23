# Microlección 3: Contexto sin ocultamiento

**Tiempo estimado:** 4 minutos

Agrega operación, elemento y correlación, pero conserva la excepción original. `throw`
dentro de `catch` relanza el error actual; crear sólo un texto pierde tipo y pila. No
uses `catch {}` vacío ni conviertas fallo en resultado exitoso.

**Libreto:** 0:00 contexto; 1:00 error original; 2:00 relanzar; 3:00 anti-patrones.

**Comprobación:** ¿qué información debe sobrevivir al agregar contexto?
