# Laboratorio 1 — Construir y validar el dossier

## Objetivo

Convertir una solicitud ambigua en un contrato operativo comprobable.

## Procedimiento

1. Revisa `datos/aurora-dossier.json` y relaciona cada campo con una decisión.
2. Ejecuta:

   ```powershell
   ./scripts/capstone/Test-AuroraDossier.ps1 -Path ./docs/misiones/12-operacion-aurora/laboratorios/datos/aurora-dossier.json
   ```

3. Copia el dossier y cambia `Approved` a `false`. Confirma que el validador lo rechaza.
4. Restaura el valor y agrega `"Password": "NoDebeExistir"`. Confirma que también se rechaza.
5. Documenta por qué una validación previa reduce el riesgo sin abrir conexiones ni efectuar cambios.

## Evidencia

Conserva las dos salidas rechazadas y la salida válida. Identifica la puerta protegida por cada regla.
