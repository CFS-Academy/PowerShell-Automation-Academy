import {modules} from './curriculum'
export type Machine={mission:number;performed:number[]}
export const fresh=(mission=1):Machine=>({mission,performed:[]})
export const normalize=(v:string)=>v.trim().replace(/\s+/g,' ').replace(/\s*\|\s*/g,' | ').replace(/\s*,\s*/g,',').replace(/\s*;\s*/g,';').replace(/\s*\{\s*/g,' { ').replace(/\s*\}\s*/g,' } ').trim().toLowerCase()
export const prompt=(_s:Machine)=>'PS C:\\Lab>'
export function run(machine:Machine,raw:string){
 const s={...machine,performed:[...machine.performed]},c=normalize(raw),m=modules[s.mission-1]
 const result=(output:string,ok=true,clear=false)=>({state:s,output,ok,clear})
 if(!m)return result('Misión desconocida.',false)
 if(['clear','clear-host','cls'].includes(c))return result('',true,true)
 if(['help','get-help'].includes(c))return result('PowerShell 7 · Simulador de entrenamiento CFS.\nComandos disponibles: Get-Help, Get-Command y los comandos específicos de la misión. Las pistas indican la sintaxis aceptada. No ejecuta scripts, red ni cambios en tu equipo.')
 if(c==='$psversiontable')return result('Name                           Value\nPSVersion                      7.4.0 (simulado)\nPSEdition                      Core\nPlatform                       Win32NT (laboratorio virtual)')
 if(c==='get-location'||c==='pwd')return result('Path\n----\nC:\\Lab')
 if(c==='get-command')return result('Comandos del reto actual:\n'+m.tasks.map(t=>t.commands[0].trim().split(/\s/)[0]).join('\n'))
 const i=m.tasks.findIndex(t=>t.commands.some(x=>normalize(x)===c))
 if(i<0)return result('Comando u opción no implementado en esta misión. Consulta la ayuda o una pista.',false)
 if(!m.tasks.slice(0,i).every((_,j)=>s.performed.includes(j)))return result('Completa los objetivos anteriores para preparar el entorno simulado.',false)
 if(!s.performed.includes(i))s.performed.push(i)
 return result(m.tasks[i].output)
}
