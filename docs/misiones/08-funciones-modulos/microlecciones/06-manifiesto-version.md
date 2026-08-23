# Microlección 6: Manifiesto, exportación y versión

**Tiempo estimado:** 5 minutos

## Libreto

**0:00–0:50.** El manifiesto `.psd1` describe módulo raíz, versión, GUID, requisitos y
miembros exportados. Es datos, no lugar para lógica operativa.

**0:50–1:45.** Lista `FunctionsToExport` explícitamente. El comodín hace invisible una
expansión accidental de la API.

**1:45–2:40.** Usa versionado semántico: parche para corrección compatible, menor para
capacidad compatible y mayor para ruptura de contrato.

**2:40–3:35.** `Test-ModuleManifest` valida estructura y archivos. Después importa y prueba
comandos; un manifiesto válido no garantiza lógica correcta.

**3:35–5:00.** Publicar implica propietario, notas de versión, compatibilidad y proceso de
retiro. Copiar carpetas no sustituye gobierno.

**Comprobación:** ¿por qué validar manifiesto e importar son pruebas distintas?
