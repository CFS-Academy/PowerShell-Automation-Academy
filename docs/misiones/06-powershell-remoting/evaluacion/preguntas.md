# Evaluación: El centro de operaciones remotas

Selecciona la mejor respuesta.

1. ¿Dónde se ejecuta el `ScriptBlock` remoto? A) Cliente B) Destino C) DNS D) CSV
2. ¿Qué define el entorno permitido? A) Endpoint B) Tabla C) Pipeline D) Alias
3. ¿Qué comando es interactivo uno-a-uno? A) Invoke-Command B) Enter-PSSession C) Get-Member D) Export-Csv
4. ¿Qué crea `Invoke-Command -ComputerName` normalmente? A) Conexión temporal B) Sesión eterna C) CIM class D) Archivo
5. ¿Cuándo conviene `New-PSSession`? A) Consulta única B) Pasos que comparten estado C) Formato D) Ayuda
6. ¿Cómo cerrar una sesión persistente? A) Clear-Host B) Remove-PSSession C) Stop-Service D) Exit
7. ¿Qué identifica el origen del resultado? A) PSComputerName B) Width C) Verb D) Culture
8. ¿Puede asumirse el orden de llegada? A) Sí B) No C) Sólo con CSV D) Sólo local
9. ¿Qué transfiere una variable local? A) Global B) Using: C) Env: D) Alias
10. ¿Qué alternativa crea contrato explícito? A) param y ArgumentList B) Invoke-Expression C) interpolación D) Format-Table
11. ¿Qué cruza la red? A) Objeto vivo B) Representación serializada C) Método vivo D) proceso
12. ¿Qué pierde normalmente un objeto deserializado? A) Propiedades B) Métodos C) Procedencia D) valores
13. ¿Dónde realizar cálculos que requieren métodos vivos? A) Destino B) Cliente después C) CSV D) DNS
14. ¿Qué demuestra `Test-WSMan`? A) Autorización total B) Respuesta WSMan C) éxito del script D) endpoint mínimo
15. ¿Autenticarse garantiza autorización? A) Sí B) No C) Sólo SSH D) Sólo dominio
16. ¿Qué práctica es insegura? A) Nombres DNS B) TrustedHosts * C) lote pequeño D) errores por host
17. ¿Qué es el segundo salto? A) Segundo pipeline B) Destino accede a otro recurso con identidad C) reintento D) serialización
18. ¿Cómo manejar 180 destinos? A) Todos sin límite B) Lotes y concurrencia medida C) RDP D) ocultar errores
19. ¿Qué debe conservarse si un host falla? A) Nada B) Estado y error correlacionado C) sólo color D) contraseña
20. ¿Cuál es el primer paso de diagnóstico? A) Desactivar firewall B) Clasificar capas y probar desde nombre/red C) TrustedHosts * D) elevar todo

Consulta [respuestas](respuestas.md) al terminar.
