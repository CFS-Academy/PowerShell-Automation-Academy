# Errores frecuentes de producción

| Error | Corrección |
|---|---|
| Verbo no aprobado | Consultar `Get-Verb` |
| Acumular todo el pipeline | Emitir en `process` |
| Conjuntos ambiguos | Contratos alternativos completos |
| Declarar ShouldProcess sin llamarlo | Encerrar el efecto |
| Exportar `*` | Lista explícita |
| Exportar helpers | Mantener API mínima |
| Rutas relativas al usuario | Usar `$PSScriptRoot` |
| Cambiar contrato sin versión mayor | Versionado semántico |
| Probar sólo manifiesto | Importar y ejecutar |
| `Import-Module -Force` en producción | Resolver versión |
| Variables exportadas | `VariablesToExport = @()` |
| Copiar módulos manualmente | Distribución gobernada |
