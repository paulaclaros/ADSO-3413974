# B4. Diccionario de datos completo del modelo lógico

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Estándar de nombrado declarado:** `snake_case` en minúsculas para todas las tablas y columnas; llaves primarias con prefijo `id_` o `codigo_`; llaves foráneas conservando el nombre exacto de la columna referenciada.

---

## 1. Tabla `fichas` (Unidades académicas de formación)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `codigo_ficha` | `VARCHAR` | `15` | `PRIMARY KEY`, `NOT NULL` | Código numérico oficial de la ficha SENA (ej. `'3413974'`). |
| `nombre_programa` | `VARCHAR` | `120` | `NOT NULL` | Denominación del programa (ej. `'Tecnólogo en Análisis y Desarrollo de Software'`). |
| `nivel_formacion` | `VARCHAR` | `30` | `NOT NULL`, `DEFAULT 'Tecnólogo'` | Nivel académico: `'Tecnólogo'`, `'Técnico'` o `'Complementaria'`. |
| `jornada` | `VARCHAR` | `20` | `NOT NULL`, `CHECK (jornada IN ('Diurna','Mañana','Tarde','Nocturna','Mixta'))` | Jornada horaria asignada a la ficha. |
| `estado_ficha` | `VARCHAR` | `20` | `NOT NULL`, `DEFAULT 'ACTIVA'` | Estado operativo: `'ACTIVA'`, `'ETAPA_PRODUCTIVA'` o `'FINALIZADA'`. |

---

## 2. Tabla `competencias` (Competencias curriculares del programa)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_competencia` | `INTEGER` | `10` | `PRIMARY KEY AUTOINCREMENT` | Identificador interno secuencial de la competencia. |
| `codigo_norma` | `VARCHAR` | `20` | `NOT NULL`, `UNIQUE` | Código oficial de la norma de competencia laboral (ej. `'220501095'`). |
| `nombre_competencia` | `VARCHAR` | `180` | `NOT NULL` | Descripción oficial de la competencia en el diseño curricular. |
| `horas_norma` | `INTEGER` | `5` | `NOT NULL`, `CHECK (horas_norma > 0)` | Duración total en horas definida por el programa (> 0). |

---

## 3. Tabla `ficha_competencias` (Tabla intermedia `N:M` entre `fichas` y `competencias`)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `codigo_ficha` | `VARCHAR` | `15` | `PK`, `FK → fichas(codigo_ficha) ON DELETE CASCADE` | Ficha a la que se programa la competencia. |
| `id_competencia` | `INTEGER` | `10` | `PK`, `FK → competencias(id_competencia) ON DELETE RESTRICT` | Competencia programada en la ficha. |
| `trimestre_programado` | `INTEGER` | `2` | `NOT NULL`, `CHECK (trimestre_programado BETWEEN 1 AND 8)` | Número de trimestre lectivo (1 a 8). |
| `horas_asignadas` | `INTEGER` | `4` | `NOT NULL`, `CHECK (horas_asignadas > 0)` | Horas programadas en el trimestre (> 0). |
| `estado_ejecucion` | `VARCHAR` | `20` | `NOT NULL`, `DEFAULT 'EN_CURSO'` | Valores permitidos: `'PENDIENTE'`, `'EN_CURSO'`, `'EVALUADA'`. |

---

## 4. Tabla `ambientes` (Salones y laboratorios de formación)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_ambiente` | `INTEGER` | `10` | `PRIMARY KEY AUTOINCREMENT` | Identificador interno del ambiente de formación. |
| `codigo_ambiente` | `VARCHAR` | `20` | `NOT NULL`, `UNIQUE` | Código físico del salón (ej. `'AMB-301'`). |
| `nombre_ambiente` | `VARCHAR` | `100` | `NOT NULL` | Nombre descriptivo (ej. `'Ambiente 301 - Sistemas'`). |
| `sede` | `VARCHAR` | `80` | `NOT NULL` | Sede del centro de formación (ej. `'Sede Comercio y Servicios'`). |
| `capacidad` | `INTEGER` | `3` | `NOT NULL`, `CHECK (capacidad BETWEEN 5 AND 100)` | Cupo máximo de aprendices en el ambiente (5 a 100). |

---

## 5. Tabla `usuarios` (Instructores, aprendices y coordinadores)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_usuario` | `INTEGER` | `10` | `PRIMARY KEY AUTOINCREMENT` | Identificador único interno del usuario. |
| `documento` | `VARCHAR` | `20` | `NOT NULL`, `UNIQUE` | Número de documento de identidad del usuario. |
| `correo` | `VARCHAR` | `120` | `NOT NULL`, `UNIQUE` | Correo institucional (`@sena.edu.co` o `@soy.sena.edu.co`). |
| `nombre_completo` | `VARCHAR` | `120` | `NOT NULL` | Nombres y apellidos completos del usuario. |
| `password_hash` | `VARCHAR` | `128` | `NOT NULL` | Hash hexadecimal de 64 caracteres derivado con algoritmo `scrypt`. |
| `password_salt` | `VARCHAR` | `64` | `NOT NULL` | Sal criptográfica individual usada para derivar `password_hash`. |
| `rol` | `VARCHAR` | `20` | `NOT NULL`, `CHECK (rol IN ('instructor','aprendiz','coordinador'))` | Rol de control de acceso RBAC en el sistema. |
| `codigo_ficha` | `VARCHAR` | `15` | `NULL`, `FK → fichas(codigo_ficha) ON DELETE SET NULL` | Ficha en la que está matriculado el aprendiz (opcional para coordinador). |
| `id_supervisor` | `INTEGER` | `10` | `NULL`, `FK → usuarios(id_usuario) ON DELETE SET NULL` | Relación recursiva hacia el coordinador o instructor líder. |
| `activo` | `INTEGER` | `1` | `NOT NULL`, `DEFAULT 1`, `CHECK (activo IN (0, 1))` | Estado de la cuenta: `1` (activa) o `0` (inactiva). |
| `fecha_creacion` | `DATETIME` | `25` | `NOT NULL` | Fecha y hora ISO-8601 de creación del registro. |

---

## 6. Tabla `telefonos_usuario` (Transformación del atributo multivaluado de teléfonos)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_usuario` | `INTEGER` | `10` | `PK`, `FK → usuarios(id_usuario) ON DELETE CASCADE` | Usuario titular del número telefónico. |
| `numero_telefono` | `VARCHAR` | `20` | `PK`, `NOT NULL` | Número telefónico móvil o fijo de contacto. |
| `tipo_telefono` | `VARCHAR` | `15` | `NOT NULL`, `DEFAULT 'MOVIL'` | Categoría del teléfono: `'MOVIL'`, `'FIJO'` o `'EMERGENCIA'`. |
| `es_principal` | `INTEGER` | `1` | `NOT NULL`, `DEFAULT 1`, `CHECK (es_principal IN (0, 1))` | Indica si es el número principal (`1`) o secundario (`0`). |

---

## 7. Tabla `sesiones_asistencia` (Sesiones de clase abiertas con código QR)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_sesion` | `INTEGER` | `10` | `PRIMARY KEY AUTOINCREMENT` | Identificador único de la sesión de formación. |
| `codigo_sesion` | `VARCHAR` | `30` | `NOT NULL`, `UNIQUE` | Código legible de sesión (ej. `'SES-3413974-01'`). |
| `token_qr_actual` | `VARCHAR` | `80` | `NOT NULL`, `UNIQUE` | Token criptográfico activo proyectado en el código QR. |
| `token_qr_anterior` | `VARCHAR` | `80` | `NULL` | Token QR inmediatamente anterior para ventana de transición. |
| `segundos_rotacion_qr` | `INTEGER` | `3` | `NOT NULL`, `DEFAULT 20`, `CHECK (segundos_rotacion_qr >= 10)` | Intervalo de rotación antifraude del QR en segundos (≥ 10 s). |
| `codigo_ficha` | `VARCHAR` | `15` | `NOT NULL`, `FK → fichas(codigo_ficha) ON DELETE RESTRICT` | Ficha convocada a la sesión de clase. |
| `id_competencia` | `INTEGER` | `10` | `NOT NULL`, `FK → competencias(id_competencia) ON DELETE RESTRICT` | Competencia evaluada durante la sesión. |
| `id_ambiente` | `INTEGER` | `10` | `NOT NULL`, `FK → ambientes(id_ambiente) ON DELETE RESTRICT` | Ambiente físico donde se desarrolla la sesión. |
| `id_instructor` | `INTEGER` | `10` | `NOT NULL`, `FK → usuarios(id_usuario) ON DELETE RESTRICT` | Instructor titular que abre y dirige la sesión. |
| `tema_sesion` | `VARCHAR` | `150` | `NOT NULL` | Tema académico tratado en la jornada. |
| `estado_sesion` | `VARCHAR` | `15` | `NOT NULL`, `CHECK (estado_sesion IN ('ACTIVA','CERRADA'))` | Estado de recepción de asistencias: `'ACTIVA'` o `'CERRADA'`. |
| `minutos_vigencia` | `INTEGER` | `3` | `NOT NULL`, `DEFAULT 15`, `CHECK (minutos_vigencia BETWEEN 5 AND 240)` | Minutos de vigencia del registro por QR (5 a 240 min). |
| `fecha_apertura` | `DATETIME` | `25` | `NOT NULL` | Marca de tiempo ISO-8601 de apertura de la sesión. |
| `fecha_expiracion` | `DATETIME` | `25` | `NOT NULL` | Marca de tiempo ISO-8601 límite para escanear el QR. |

---

## 8. Tabla `asistencias` (Registros de asistencia por sesión y aprendiz)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_asistencia` | `INTEGER` | `10` | `PRIMARY KEY AUTOINCREMENT` | Identificador único del registro de asistencia (`UNIQUE(id_sesion, id_aprendiz)`). |
| `id_sesion` | `INTEGER` | `10` | `NOT NULL`, `FK → sesiones_asistencia(id_sesion) ON DELETE CASCADE` | Sesión de clase a la que corresponde la asistencia. |
| `id_aprendiz` | `INTEGER` | `10` | `NOT NULL`, `FK → usuarios(id_usuario) ON DELETE CASCADE` | Aprendiz que registra su asistencia en la sesión. |
| `id_registrado_por` | `INTEGER` | `10` | `NULL`, `FK → usuarios(id_usuario) ON DELETE SET NULL` | Usuario que efectuó el registro (el propio aprendiz en QR o el instructor en MANUAL). |
| `estado_asistencia` | `VARCHAR` | `15` | `NOT NULL`, `CHECK (estado_asistencia IN ('PRESENTE','TARDANZA','AUSENTE','EXCUSADO'))` | Estado oficial asignado al aprendiz en la jornada. |
| `metodo_registro` | `VARCHAR` | `10` | `NOT NULL`, `CHECK (metodo_registro IN ('QR','MANUAL'))` | Canal de captura utilizado: `'QR'` o `'MANUAL'`. |
| `observacion` | `VARCHAR` | `250` | `NOT NULL`, `DEFAULT ''` | Justificación o nota de auditoría del registro. |
| `codigo_comprobante` | `VARCHAR` | `35` | `NOT NULL`, `UNIQUE` | Código único del comprobante digital (ej. `'REC-3413974-0001'`). |
| `fecha_hora_registro` | `DATETIME` | `25` | `NOT NULL` | Fecha y hora exacta de marcación o actualización. |

---

## 9. Tabla `excusas_soporte` (Entidad débil de soportes de inasistencia justificada)

| Columna | Tipo de dato | Tamaño | Restricciones (`PK/FK/NULL`) | Dominio y descripción |
| :--- | :---: | :---: | :--- | :--- |
| `id_asistencia` | `INTEGER` | `10` | `PK`, `FK → asistencias(id_asistencia) ON DELETE CASCADE` | Registro de asistencia en estado `EXCUSADO` que respalda. |
| `num_secuencia` | `INTEGER` | `2` | `PK`, `NOT NULL`, `CHECK (num_secuencia >= 1)` | Número secuencial del anexo o soporte dentro de la misma asistencia. |
| `tipo_excusa` | `VARCHAR` | `30` | `NOT NULL`, `CHECK (tipo_excusa IN ('MEDICA','CALAMIDAD','INSTITUCIONAL'))` | Categoría del motivo de inasistencia justificada. |
| `entidad_emisora` | `VARCHAR` | `100` | `NOT NULL` | EPS, entidad médica o dependencia SENA que emite la constancia. |
| `referencia_documento` | `VARCHAR` | `60` | `NOT NULL` | Radicado o código de verificación del soporte documental. |
| `fecha_emision` | `DATE` | `10` | `NOT NULL` | Fecha de expedición del documento de soporte (`AAAA-MM-DD`). |
| `estado_revision` | `VARCHAR` | `20` | `NOT NULL`, `DEFAULT 'APROBADA'` | Estado de validación por el instructor: `'PENDIENTE'`, `'APROBADA'`, `'RECHAZADA'`. |
