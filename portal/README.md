# PowerShell Automation Academy — Portal gamificado v0.1.0

Complemento interactivo de la biblioteca de CFS Academy. No sustituye los materiales originales.
**Fuente:** las 12 misiones de la academia en el repositorio CFS-Academy/PowerShell-Automation-Academy, rama main (base del desarrollo: 314b0b253ed8f3f481b9a89deed166838c24ce63). Se integran 72 microlecciones, 36 laboratorios y el banco de 230 preguntas; las opciones se rotan para evitar sesgo de posición. El portal enlaza al contenido original.

## Ejecutar
Requisitos: Node.js 24 y npm. Dentro de `portal/` (o la carpeta del paquete):
```bash
npm ci
npm run dev
```
Abrir http://localhost:5173.
```bash
npm test
npm run build
npm run preview
```
Para abrir dist ya compilado: `cd dist && python3 -m http.server 8080`.

## Diseño del juego
- 12 misiones en el orden curricular original, 3 retos por misión.
- 5 preguntas seleccionadas del banco por misión, 100% de aciertos y tres retos para finalizar. Banco completo opcional con feedback; no aumenta XP.
- 500 XP y una insignia por misión; 6.000 XP al completar la ruta. Rangos: Aprendiz, Explorador PowerShell, Operador PowerShell, Script Engineer, Automation Engineer, Automation Architect.
- Cuatro perfiles/avatares, pistas sin penalización y progreso persistente local.
- El simulador reconoce un conjunto explícito de comandos por misión; conserva el avance de los desafíos en orden. No ejecuta PowerShell real, scripts, red, credenciales ni acciones sobre equipos. La estación Windows es ficticia. Las salidas son ilustrativas. Los retos de Aurora son un ensayo introductorio; la operación integral real requiere los laboratorios originales y revisión de evidencias.
- Los laboratorios exigen una VM aislada; CIM/Registro/WinRM y algunos comandos requieren Windows. No habilitar remoting ni cambiar seguridad en equipos no autorizados.
- Sin autenticación ni sincronización entre dispositivos. Las insignias y XP son reconocimiento interno de CFS Academy, no una certificación oficial.

## Infraestructura y publicación
Terraform en `infrastructure/terraform`: resource group y Static Web Apps Free separados de T.U.X. No se aprovisiona Azure durante el desarrollo. Los workflows de CI/deploy están en la raíz del repositorio, no dentro de portal. El workflow de deployment solo permite main y confirmación PUBLICAR.
El paquete local incluye las plantillas de workflows; al integrarlo en el repo deben quedar en .github/workflows en la raíz.

```bash
cd infrastructure/terraform
export TF_VAR_subscription_id="$(az account show --query id -o tsv)"
terraform init
terraform validate
terraform plan -out=ps.tfplan
# Revisar SKU Free, 2 recursos nuevos, 0 modificaciones, 0 destrucciones.
# Solo con aprobación de aprovisionamiento:
terraform apply ps.tfplan
terraform output -raw hostname
```
No compartir tokens ni estado Terraform. Tras autorización, configurar el secret dedicado:
```bash
az staticwebapp secrets list --name swa-cfs-powershell-pilot \
  --resource-group rg-powershell-academy-pilot --query properties.apiKey -o tsv |
  gh secret set AZURE_POWERSHELL_STATIC_WEB_APPS_API_TOKEN \
  --repo CFS-Academy/PowerShell-Automation-Academy
# Solo después de aprobar publicación y fusionar el PR:
gh workflow run portal-deploy.yml --ref main -f confirm=PUBLICAR \
  --repo CFS-Academy/PowerShell-Automation-Academy
```
El portal publicado será público. No se reutiliza el token ni el recurso Azure de T.U.X.
