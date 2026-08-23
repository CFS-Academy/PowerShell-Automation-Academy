# Microlección 1: Anatomía del error

**Tiempo estimado:** 4 minutos

Un error no terminante escribe al error stream y puede continuar; uno terminante detiene
la instrucción o alcance. `ErrorRecord` contiene excepción, categoría, identificador,
destino y detalles. `$Error[0]` ayuda a investigar, pero no es contrato de aplicación.

**Libreto:** 0:00 problema; 0:45 streams; 1:30 ErrorRecord; 2:30 terminación; 3:20 cierre.

**Comprobación:** ¿por qué ver texto rojo no demuestra que `catch` se ejecutará?
