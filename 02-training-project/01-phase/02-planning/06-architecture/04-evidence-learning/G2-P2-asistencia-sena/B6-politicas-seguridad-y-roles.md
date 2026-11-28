# B6. Políticas de seguridad de los datos y matriz de roles (RBAC)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA

---

## 1. Políticas de seguridad de los datos (6 Políticas: 2 por cada principio CIA)

| # | Principio de Seguridad | Nombre de la Política | Medida técnica concreta aplicada sobre las tablas y columnas de nuestro caso |
| :---: | :--- | :--- | :--- |
| **POL-01** | **Confidencialidad** | **Derivación de contraseñas con Hash y Sal (`scrypt`)** | Las contraseñas de la tabla `usuarios` **nunca se guardan en texto plano ni con cifrado reversible**; al crear o cambiar clave se genera una sal aleatoria individual en `usuarios.password_salt` y se almacena en `usuarios.password_hash` el resumen derivado con **`scrypt` (32 bytes)**, comparándolo en login con `crypto.timingSafeEqual`. |
| **POL-02** | **Confidencialidad** | **Tráfico en tránsito protegido por TLS 1.3 y ocultamiento de nómina en móvil** | Toda petición entre los navegadores y la API viaja sobre **`HTTPS / TLS 1.3`** para proteger credenciales y tokens QR. Además, el endpoint móvil de escaneo QR no consulta ni expone las columnas `usuarios.documento`, `usuarios.nombre_completo` ni `telefonos_usuario.numero_telefono` de otros compañeros de la ficha. |
| **POL-03** | **Integridad** | **Unicidad transaccional anti-duplicados y validación de QR dinámico** | La tabla `asistencias` aplica la restricción física **`UNIQUE(id_sesion, id_aprendiz)`** junto con `CHECK (estado_asistencia IN ('PRESENTE','TARDANZA','AUSENTE','EXCUSADO'))`, impidiendo que un aprendiz inserte más de una asistencia por sesión, mientras que `sesiones_asistencia.token_qr_actual` rota cada 20 s. |
| **POL-04** | **Integridad** | **Trazabilidad de autoría en registros manuales y reglas `ON DELETE`** | Todo cambio manual en `asistencias` con `metodo_registro = 'MANUAL'` obliga a registrar en `asistencias.id_registrado_por` la llave foránea del instructor responsable y una `observacion` no vacía. Las llaves foráneas hacia `sesiones_asistencia` usan `ON DELETE RESTRICT` desde catálogos para impedir borrar fichas o competencias con historial académico. |
| **POL-05** | **Disponibilidad** | **Copias de seguridad automáticas diarias y prueba semanal de restauración** | El archivo relacional `asistencia.sqlite` (que aloja las 9 tablas del sistema) se respalda automáticamente todos los días a las `23:30` mediante copia transaccional `.backup` comprimida y retenida por 30 días, ejecutando una **prueba de restauración verificada cada viernes** en un entorno aislado para garantizar un `RPO < 24 h` y `RTO < 15 min`. |
| **POL-06** | **Disponibilidad** | **Contingencia operativa de captura manual ante fallas de red o dispositivo** | Si un aprendiz carece de celular o se presenta intermitencia en el Wi-Fi del salón durante la ventana del QR, el sistema mantiene habilitada para el rol `instructor` la operación de marcación manual directa sobre la tabla `asistencias`, garantizando que la toma de asistencia de la clase nunca se detenga. |

---

## 2. Matriz de permisos por roles contra las 9 tablas del modelo lógico (4 Roles)

| Tabla del Modelo Lógico (`B2`) | Rol 1: `aprendiz` | Rol 2: `instructor` | Rol 3: `coordinador` | Rol 4: `admin_bd` (Soporte TI) |
| :--- | :--- | :--- | :--- | :--- |
| **`fichas`** | `SELECT` *(solo su ficha)* | `SELECT` *(fichas asignadas)* | `SELECT, INSERT, UPDATE` | `SELECT` *(mantenimiento)* |
| **`competencias`** | `SELECT` | `SELECT` | `SELECT, INSERT, UPDATE` | `SELECT` |
| **`ficha_competencias`** | `SELECT` *(solo su ficha)* | `SELECT` | `SELECT, INSERT, UPDATE, DELETE` | `SELECT` |
| **`ambientes`** | `SELECT` | `SELECT` | `SELECT, INSERT, UPDATE` | `SELECT` |
| **`usuarios`** | `SELECT` *(solo su propio perfil)* | `SELECT` *(aprendices de su ficha)* | `SELECT, INSERT, UPDATE` *(activar/desactivar)* | `SELECT, UPDATE` *(solo hashes/bloqueos)* |
| **`telefonos_usuario`** | `SELECT, INSERT, UPDATE` *(solo los suyos)* | `SELECT` *(contacto académico)* | `SELECT, INSERT, UPDATE, DELETE` | *Sin acceso a datos personales* |
| **`sesiones_asistencia`** | `SELECT` *(solo sesión activa al escanear QR)* | `SELECT, INSERT, UPDATE` *(abrir, rotar QR, cerrar)* | `SELECT` *(auditoría global)* | `SELECT` |
| **`asistencias`** | `SELECT` *(solo las suyas)*, `INSERT` *(solo vía QR propio)* | `SELECT, INSERT, UPDATE` *(registro/corrección manual)* | `SELECT` *(reportes y alertas de deserción)* | `SELECT` *(solo respaldo)* |
| **`excusas_soporte`** | `SELECT` *(solo las suyas)* | `SELECT, INSERT, UPDATE` *(registrar y aprobar excusa)* | `SELECT, UPDATE` *(auditoría)* | *Sin acceso* |

---

## 3. Tratamiento de datos personales (Cumplimiento de la Ley 1581 de 2012 y Decreto 1074 de 2015)

1. **Datos personales recolectados:** Número de documento (`usuarios.documento`), nombre completo (`usuarios.nombre_completo`), correo institucional (`usuarios.correo`), teléfono (`telefonos_usuario.numero_telefono`) y motivos de incapacidad/excusa (`excusas_soporte.referencia_documento`).
2. **Finalidad estricta del tratamiento:** Uso exclusivamente académico e institucional dentro del SENA para el control de asistencia a jornadas de formación, seguimiento a alertas tempranas de deserción estudiantil y auditoría de excusas.
3. **Autorización y derechos del titular (Habeas Data):** Al momento del registro o activación de cuenta, el usuario acepta de forma expresa la política de tratamiento de datos del SENA; el titular puede conocer, actualizar y rectificar sus datos de contacto a través de coordinación académica, y en este repositorio público solo se utilizan datos ficticios de prueba.
