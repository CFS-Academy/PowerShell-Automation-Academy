import m1 from './data/m1.json';import m2 from './data/m2.json';import m3 from './data/m3.json';import m4 from './data/m4.json';import m5 from './data/m5.json';import m6 from './data/m6.json';import m7 from './data/m7.json';import m8 from './data/m8.json';import m9 from './data/m9.json';import m10 from './data/m10.json';import m11 from './data/m11.json';import m12 from './data/m12.json'
export type Task={title:string;description:string;hint:string;commands:string[];output:string}
export type Question={prompt:string;options:string[];answer:number;why:string}
const t=(title:string,description:string,command:string,output:string,...aliases:string[]):Task=>({title,description,hint:command,commands:[command,...aliases],output})
const configs=[
{topic:'Descubrimiento y cmdlets',icon:'>_',badge:'Explorador de comandos',summary:'Descubre capacidades antes de ejecutar.',tasks:[
t('Descubre el comando','Lista los comandos con sustantivo Process.','Get-Command -Noun Process','CommandType Name\n----------- ----\nCmdlet      Get-Process\nCmdlet      Stop-Process\nCmdlet      Wait-Process'),
t('Consulta la ayuda','Obtén ejemplos de Get-Process.','Get-Help Get-Process -Examples','EXAMPLES\nGet-Process\nGet-Process -Name pwsh'),
t('Inspecciona el objeto','Envía procesos a Get-Member para identificar su tipo.','Get-Process | Get-Member','TypeName: System.Diagnostics.Process\nName        MemberType\n----        ----------\nId          Property\nProcessName Property\nCPU         ScriptProperty')]},
{topic:'Pipeline de objetos',icon:'⌁',badge:'Arquitecto del pipeline',summary:'Filtra, selecciona y mide objetos.',tasks:[
t('Filtra los procesos','Selecciona los procesos con CPU superior a 10.','Get-Process | Where-Object { $_.CPU -gt 10 }','Id   ProcessName CPU\n101  pwsh        22.5\n223  explorer    15.0'),
t('Proyecta propiedades','Selecciona ProcessName e Id.','Get-Process | Select-Object ProcessName, Id','ProcessName Id\n----------- --\npwsh        101\nexplorer    223\nnotepad     556','Get-Process | Select-Object ProcessName,Id'),
t('Cuenta los procesos','Cuenta los objetos de Get-Process.','Get-Process | Measure-Object','Count : 3')]},
{topic:'Proveedores y rutas',icon:'▤',badge:'Cartógrafo de almacenes',summary:'Descubre PSDrives y valida rutas.',tasks:[
t('Descubre proveedores','Enumera los proveedores de la estación Windows simulada.','Get-PSProvider','Name        Drives\nFileSystem  {C}\nEnvironment {Env}\nRegistry    {HKLM, HKCU}\nVariable    {Variable}'),
t('Enumera unidades','Identifica los PSDrives disponibles.','Get-PSDrive','Name Provider\nC    FileSystem\nEnv  Environment\nHKCU Registry\nHKLM Registry'),
t('Verifica una ruta literal','Comprueba que el archivo de inventario existe sin interpretar comodines.','Test-Path -LiteralPath C:\\Lab\\inventario.csv','True')]},
{topic:'Informes y serialización',icon:'▥',badge:'Ingeniero de informes',summary:'Genera datos reutilizables y verifica artefactos.',tasks:[
t('Selecciona el modelo','Proyecta el nombre e ID antes de exportar.','Get-Process | Select-Object ProcessName, Id','ProcessName Id\n----------- --\npwsh        101\nexplorer    223\nnotepad     556','Get-Process | Select-Object ProcessName,Id'),
t('Exporta datos','Exporta la proyección a CSV sin información de tipo.','Get-Process | Select-Object ProcessName,Id | Export-Csv -Path C:\\Lab\\procesos.csv -NoTypeInformation','[Entorno simulado] C:\\Lab\\procesos.csv creado.','Get-Process | Select-Object ProcessName, Id | Export-Csv -Path C:\\Lab\\procesos.csv -NoTypeInformation'),
t('Reimporta y valida','Cuenta las filas del CSV generado.','Import-Csv C:\\Lab\\procesos.csv | Measure-Object','Count : 3')]},
{topic:'Administración CIM',icon:'◈',badge:'Observador CIM',summary:'Descubre clases y consulta Windows sin cambios.',tasks:[
t('Descubre una clase','Consulta los metadatos de Win32_OperatingSystem.','Get-CimClass -ClassName Win32_OperatingSystem','CimClassName          CimClassProperties\nWin32_OperatingSystem {Caption, Version, BuildNumber, ...}'),
t('Consulta instancias','Obtén solo Caption y Version del sistema operativo simulado.','Get-CimInstance -ClassName Win32_OperatingSystem -Property Caption,Version','Caption                            Version\nMicrosoft Windows Server (lab)      10.0.20348'),
t('Filtra discos locales','Consulta discos lógicos con DriveType igual a 3.','Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3"','DeviceID DriveType Size        FreeSpace\nC:       3         128849018880 53687091200')]},
{topic:'PowerShell Remoting',icon:'⌘',badge:'Operador remoto',summary:'Diseña sesiones, procedencia y cierre.',tasks:[
t('Crea sesión simulada','Abre una PSSession hacia LAB01 en el entorno ficticio.','New-PSSession -ComputerName LAB01','Id Name     ComputerName State\n1  WinRM1   LAB01        Opened'),
t('Consulta origen','Ejecuta una consulta de hostname en LAB01.','Invoke-Command -ComputerName LAB01 -ScriptBlock { hostname }','LAB01'),
t('Libera la sesión','Elimina la sesión con ID 1.','Remove-PSSession -Id 1','[Entorno simulado] Sesión 1 cerrada.')]},
{topic:'Scripts confiables',icon:'{}',badge:'Forjador de scripts',summary:'Diseña parámetros, ayuda y contratos.',tasks:[
t('Inspecciona script','Consulta la ayuda del script didáctico Get-StaleFileInventory.ps1.','Get-Help .\\Get-StaleFileInventory.ps1 -Examples','EXAMPLES\n.\\Get-StaleFileInventory.ps1 -Path C:\\Lab -OlderThanDays 30'),
t('Consulta los parámetros','Explora el comando y sus parámetros conocidos.','Get-Command .\\Get-StaleFileInventory.ps1 -Syntax','Get-StaleFileInventory.ps1 -Path <String> [-OlderThanDays <Int32>] [<CommonParameters>]'),
t('Valida una llamada','Ejecuta el script de inventario ficticio sobre C:\\Lab con umbral 30 días.',' .\\Get-StaleFileInventory.ps1 -Path C:\\Lab -OlderThanDays 30','Path                           AgeDays\nC:\\Lab\\old-report.txt          45')]},
{topic:'Funciones y módulos',icon:'⬢',badge:'Maestro modular',summary:'Importa, descubre y delimita la interfaz.',tasks:[
t('Importa un módulo','Carga el módulo didáctico CfsFileTools.','Import-Module CfsFileTools','[Entorno simulado] CfsFileTools importado.'),
t('Descubre su contrato','Lista los comandos exportados por el módulo.','Get-Command -Module CfsFileTools','CommandType Name\nFunction    Get-CfsStaleFile'),
t('Consulta el manifiesto','Muestra el módulo cargado.','Get-Module CfsFileTools','ModuleType Version Name\nScript     1.0.0   CfsFileTools')]},
{topic:'Diagnóstico y errores',icon:'⚠',badge:'Analista de incidentes',summary:'Captura fallos y conserva contexto.',tasks:[
t('Provoca un fallo controlado','Consulta una ruta inexistente y captura su ErrorRecord con try/catch.','try { Get-Item C:\\Lab\\ausente.txt -ErrorAction Stop } catch { $_.Exception.Message }','Cannot find path C:\\Lab\\ausente.txt because it does not exist.'),
t('Inspecciona el último error','Consulta la categoría del ErrorRecord más reciente.','$Error[0].CategoryInfo','Category   : ObjectNotFound\nTargetName : C:\\Lab\\ausente.txt'),
t('Emite evidencia estructurada','Convierte un objeto de estado ficticio a JSON.','[pscustomobject]@{Status="Failed";Target="LAB01"} | ConvertTo-Json','{\n  "Status": "Failed",\n  "Target": "LAB01"\n}')]},
{topic:'Ejecución segura',icon:'⬡',badge:'Guardián de cambios',summary:'Revisa políticas y simula efectos.',tasks:[
t('Revisa la política','Inspecciona políticas por ámbito, sin modificarlas.','Get-ExecutionPolicy -List','Scope         ExecutionPolicy\nMachinePolicy Undefined\nUserPolicy    Undefined\nProcess       Undefined\nCurrentUser   RemoteSigned\nLocalMachine  RemoteSigned'),
t('Valida procedencia','Consulta la firma del script de laboratorio.','Get-AuthenticodeSignature C:\\Lab\\inventario.ps1','Status : Valid\nPath   : C:\\Lab\\inventario.ps1\n[Resultado ficticio; no constituye aprobación de código]'),
t('Simula un cambio','Usa -WhatIf para simular eliminar un archivo de prueba, sin borrarlo.','Remove-Item C:\\Lab\\prueba.txt -WhatIf','What if: Performing the operation "Remove File" on target "C:\\Lab\\prueba.txt".')]},
{topic:'Jobs y operaciones programadas',icon:'◴',badge:'Orquestador de operaciones',summary:'Gestiona el ciclo de vida de trabajo.',tasks:[
t('Inicia un job','Inicia un trabajo ficticio llamado Inventario.','Start-Job -Name Inventario -ScriptBlock { Get-Date }','Id Name       State\n1  Inventario Running'),
t('Espera su conclusión','Espera la terminación del job Inventario.','Wait-Job -Name Inventario','Id Name       State\n1  Inventario Completed'),
t('Recupera sus resultados','Recibe la salida del job completado.','Receive-Job -Name Inventario','23 de diciembre de 2026 09:00:00 (fecha simulada)')]},
{topic:'Proyecto integrador',icon:'◎',badge:'Comandante Aurora',summary:'Integra inventario, evidencia y validación.',tasks:[
t('Obtén el inventario','Proyecta nombre y versión del sistema operativo simulado.','Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version','Caption                       Version\nMicrosoft Windows Server (lab) 10.0.20348'),
t('Genera evidencia','Exporta nombre y versión a un CSV para Aurora.','Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version | Export-Csv C:\\Lab\\aurora.csv -NoTypeInformation','[Entorno simulado] C:\\Lab\\aurora.csv creado.'),
t('Prueba el artefacto','Reimporta y cuenta las filas de Aurora.','Import-Csv C:\\Lab\\aurora.csv | Measure-Object','Count : 1')]}
]
export const modules=[m1,m2,m3,m4,m5,m6,m7,m8,m9,m10,m11,m12].map((m,i)=>({...m,...configs[i],bank:m.quiz,quiz:[...new Set([0,Math.floor(m.quiz.length/4),Math.floor(m.quiz.length/2),Math.floor(m.quiz.length*3/4),m.quiz.length-1])].map(n=>m.quiz[n])}))
export type Module=typeof modules[number]
