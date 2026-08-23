# Laboratorio 1: Importar e inspeccionar

```powershell
Test-ModuleManifest ./modules/CfsFileTools/CfsFileTools.psd1
Import-Module ./modules/CfsFileTools/CfsFileTools.psd1 -Force
Get-Command -Module CfsFileTools
Get-Help Get-CfsStaleFile -Full
```

Comprueba que sólo exista `Get-CfsStaleFile` y que el helper privado no sea invocable.
El éxito exige manifiesto válido, ayuda visible y superficie pública exacta.
