import {modules} from './curriculum'
export const avatars=[{id:'operator',symbol:'⌘',name:'SysAdmin',desc:'Infraestructura y operaciones'},{id:'devops',symbol:'∞',name:'DevOps Engineer',desc:'Automatización y despliegues'},{id:'security',symbol:'⬡',name:'Hacker ético',desc:'Seguridad y diagnóstico'},{id:'explorer',symbol:'✦',name:'Explorador PowerShell',desc:'Descubrimiento y scripting'}]
export type Profile={name:string;avatar:string;completed:number[];solved:Record<number,number[]>}
export const blank=():Profile=>({name:'',avatar:'operator',completed:[],solved:{}})
export const key='cfs-powershell-v0.1.0'
export const xp=(p:Profile)=>p.completed.length*500
export function rank(p:Profile){const n=xp(p);return n>=6000?'Automation Architect':n>=4500?'Automation Engineer':n>=3000?'Script Engineer':n>=1500?'Operador PowerShell':n>=500?'Explorador PowerShell':'Aprendiz'}
export const unlocked=(p:Profile,id:number)=>id===1||p.completed.includes(id-1)
export function load():Profile{try{const raw=JSON.parse(localStorage.getItem(key)||'null');if(!raw||typeof raw.name!=='string')return blank();const completed:number[]=[];for(const m of modules){if(Array.isArray(raw.completed)&&raw.completed.includes(m.id))completed.push(m.id);else break}const solved:Record<number,number[]>={};for(const m of modules){const list=raw.solved?.[m.id];if(Array.isArray(list))solved[m.id]=[...new Set<number>(list.filter((i:unknown)=>Number.isInteger(i)&&Number(i)>=0&&Number(i)<m.tasks.length))]}return {name:raw.name.slice(0,32),avatar:avatars.some(a=>a.id===raw.avatar)?raw.avatar:'operator',completed,solved}}catch{return blank()}}
export function finish(p:Profile,id:number,answers:number[]):Profile{const m=modules[id-1];if(!m||!unlocked(p,id)||p.completed.includes(id)||m.tasks.some((_,i)=>!p.solved[id]?.includes(i))||m.quiz.some((q,i)=>answers[i]!==q.answer))return p;return {...p,completed:[...p.completed,id]}}
