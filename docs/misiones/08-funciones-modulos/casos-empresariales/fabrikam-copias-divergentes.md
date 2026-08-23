# Caso empresarial: Fabrikam y las copias divergentes

Tres equipos mantienen copias de `Get-Inventory.ps1` con campos diferentes. Diseña un
módulo central con propietario, API pública mínima, helper privado, manifiesto, pruebas,
versionado semántico y notas de versión. La distribución debe fijar versiones y permitir
reversión; importar siempre “la última” no es control de cambios.
