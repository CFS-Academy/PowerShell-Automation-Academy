import {describe,it,expect} from 'vitest'
import {modules} from '../src/curriculum'
import {fresh,run,normalize} from '../src/engine'
import {blank,finish,rank,unlocked,xp} from '../src/progress'
describe('material original',()=>{
 it('conserva las 12 misiones, 72 microlecciones, 36 laboratorios y 230 preguntas',()=>{expect(modules).toHaveLength(12);expect(modules.reduce((n,m)=>n+m.lesson.length,0)).toBe(72);expect(modules.reduce((n,m)=>n+m.labs.length,0)).toBe(36);expect(modules.reduce((n,m)=>n+m.bank.length,0)).toBe(230);for(const m of modules){expect(m.quiz).toHaveLength(5);expect(m.tasks).toHaveLength(3);expect(m.bank.every(q=>q.options.length===4&&q.answer>=0&&q.answer<4&&q.prompt)).toBe(true)}})
 for(const m of modules)it('resuelve misión '+m.id,()=>{let s=fresh(m.id);expect(run(s,m.tasks[1].commands[0]).ok).toBe(false);for(const t of m.tasks){const r=run(s,t.commands[0]);expect(r.ok,t.title).toBe(true);expect(r.output).toBe(t.output);s=r.state}expect(s.performed).toEqual([0,1,2])})
})
describe('simulador aislado',()=>{
 it('reconoce cmdlets sin distinguir mayúsculas y espacios',()=>expect(normalize(' GET-PROCESS|Select-Object Name, ID ')).toBe('get-process | select-object name,id'))
 it('no ejecuta comandos arbitrarios ni conexiones',()=>{expect(run(fresh(1),'Invoke-Expression "Get-ChildItem"').ok).toBe(false);expect(run(fresh(6),'Invoke-Command -ComputerName realhost -ScriptBlock { hostname }').ok).toBe(false);expect(run(fresh(10),'Remove-Item C:\\Lab\\prueba.txt').ok).toBe(false)})
 it('acepta ayuda, reset y estado común',()=>{expect(run(fresh(),'Get-Help').ok).toBe(true);expect(run(fresh(),'Clear-Host').clear).toBe(true);expect(run(fresh(),'$PSVersionTable').output).toContain('7.4')})
})
describe('gamificación',()=>{
 it('impide acreditar una misión cerrada, incompleta o mal evaluada',()=>{let p=blank();expect(unlocked(p,2)).toBe(false);expect(finish(p,1,modules[0].quiz.map(q=>q.answer))).toBe(p);p={...p,solved:{1:[0,1,2],2:[0,1,2]}};expect(finish(p,2,modules[1].quiz.map(q=>q.answer))).toBe(p);expect(finish(p,1,[-1,-1,-1,-1,-1])).toBe(p)})
 it('acredita 6000 XP sin duplicarlos al repetir',()=>{let p=blank();for(const m of modules){p={...p,solved:{...p.solved,[m.id]:[0,1,2]}};const a=m.quiz.map(q=>q.answer);p=finish(p,m.id,a);expect(xp(p)).toBe(m.id*500);expect(finish(p,m.id,a)).toBe(p)}expect(rank(p)).toBe('Automation Architect')})
})
