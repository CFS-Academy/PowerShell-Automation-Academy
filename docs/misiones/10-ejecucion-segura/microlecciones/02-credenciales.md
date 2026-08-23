# Microlección 2: Credenciales sin incrustar

**Tiempo estimado:** 5 minutos

`Get-Credential` crea `PSCredential` para uso interactivo, no para guardarlo en código.
`SecureString` reduce exposición accidental, pero puede convertirse a texto y no es una
bóveda. Prefiere autenticación sin contraseña o SecretManagement con vault aprobado.
**Libreto:** 0:00 PSCredential; 1:20 límites; 2:40 vault; 4:00 rotación.
