# Microlección 2: El mapa del observatorio

**Tiempo estimado:** 4 minutos

## Resultado

Distinguirás espacio de nombres, proveedor, clase, propiedad, método e instancia.

## Libreto

**0:00–0:45.** Un espacio de nombres es un catálogo lógico. `root/cimv2` es el catálogo predeterminado más habitual, no una carpeta del disco.

**0:45–1:35.** El proveedor obtiene información del componente. La clase describe el contrato: propiedades disponibles, claves y métodos.

**1:35–2:30.** `Win32_OperatingSystem` es una clase. El sistema operativo instalado es una instancia. PowerShell devuelve un objeto CIM que representa esa captura.

**2:30–3:20.** Propiedades como `Caption` observan estado. Métodos pueden ejecutar una operación. Descubrir un método no autoriza invocarlo.

**3:20–4:00.** Registra espacio, clase, propósito, propiedades y cardinalidad esperada antes de consultar.

```powershell
Get-CimClass Win32_OperatingSystem |
  Select-Object CimClassName,CimClassProperties,CimClassMethods
```

**Comprobación:** ¿por qué una clase no equivale al equipo real observado?
