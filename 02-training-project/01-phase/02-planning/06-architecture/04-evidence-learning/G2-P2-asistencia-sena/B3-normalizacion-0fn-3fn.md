# B3. Evidencia de normalización paso a paso (0FN → 1FN → 2FN → 3FN)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA

---

## 1. Caso de Normalización #1: Tabla con **Llave Compuesta** y **Dependencia Parcial (2FN)**
*(Origen: Programación académica de competencias y teléfonos por ficha)*

### Paso 0: Estado Inicial No Normalizado (`0FN`)
En una hoja de cálculo inicial de programación académica se guardaban en una sola fila los datos de la ficha, la competencia y varios teléfonos de contacto separados por comas:

`Programacion_0FN (codigo_ficha, nombre_programa, jornada, id_competencia, codigo_norma, nombre_competencia, horas_norma, trimestre_programado, horas_asignadas, telefonos_vocero_lista)`

| codigo_ficha | nombre_programa | jornada | id_competencia | nombre_competencia | trimestre_programado | horas_asignadas | telefonos_vocero_lista *(no atómico)* |
| :---: | :--- | :---: | :---: | :--- | :---: | :---: | :--- |
| `3413974` | ADSO | Diurna | `10` | Evaluar requisitos | `1` | `120` | `3105550101, 3158880202` |

- **Problema en `0FN`:** La columna `telefonos_vocero_lista` contiene múltiples valores separados por coma en una sola celda (atributo multivaluado/grupo repetido).

---

### Paso 1: Primera Forma Normal (`1FN` — Atomicidad y eliminación de grupos repetidos)
- **Regla aplicada:** Garantizar que cada atributo contenga un único valor atómico y separar el atributo multivaluado de teléfonos a la tabla `telefonos_usuario(id_usuario, numero_telefono, tipo_telefono)`.
- **Tabla resultante en `1FN` con llave primaria compuesta `PK(codigo_ficha, id_competencia)`:**

`Ficha_Competencia_1FN (PK codigo_ficha, PK id_competencia, nombre_programa, jornada, codigo_norma, nombre_competencia, horas_norma, trimestre_programado, horas_asignadas, estado_ejecucion)`

- **Dependencias funcionales identificadas en `1FN`:**
  1. `(codigo_ficha, id_competencia) → trimestre_programado, horas_asignadas, estado_ejecucion` *(Dependencia funcional completa de toda la llave compuesta)*.
  2. `codigo_ficha → nombre_programa, jornada` *(**Violación de 2FN — Dependencia Funcional Parcial:** depende solo de la primera mitad de la llave compuesta)*.
  3. `id_competencia → codigo_norma, nombre_competencia, horas_norma` *(**Violación de 2FN — Dependencia Funcional Parcial:** depende solo de la segunda mitad de la llave compuesta)*.

---

### Paso 2: Segunda Forma Normal (`2FN` — Eliminación de dependencias funcionales parciales)
- **Regla aplicada:** Toda columna que no sea parte de la llave primaria compuesta debe depender de la **llave compuesta completa** `(codigo_ficha, id_competencia)` y no solo de una parte de ella. Extraemos las dependencias parciales a dos tablas maestras independientes:

1. **Tabla `fichas`** (donde todo depende de `codigo_ficha`):
   - `codigo_ficha → nombre_programa, nivel_formacion, jornada, estado_ficha`
2. **Tabla `competencias`** (donde todo depende de `id_competencia`):
   - `id_competencia → codigo_norma, nombre_competencia, horas_norma`
3. **Tabla intermedia `ficha_competencias` en `2FN`**:
   - `(codigo_ficha, id_competencia) → trimestre_programado, horas_asignadas, estado_ejecucion`

---

### Paso 3: Tercera Forma Normal (`3FN` — Verificación de ausencia de dependencias transitivas)
- **Verificación en `ficha_competencias`, `fichas` y `competencias`:** Ningún atributo no clave (`trimestre_programado`, `horas_asignadas`, `estado_ejecucion`) determina a otro atributo no clave. Por tanto, las tres tablas quedan en **`3FN`** sin redundancia ni anomalías de actualización.

---

## 2. Caso de Normalización #2: Tabla con **Dependencia Funcional Transitiva (3FN)**
*(Origen: Sabana de registro de asistencias por sesión)*

### Paso 0: Estado Inicial No Normalizado (`0FN`)
En el reporte plano original de asistencia se guardaban los datos de la marcación junto con los datos del aprendiz, del salón y múltiples soportes de excusa en una celda:

`Sabana_Asistencia_0FN (id_asistencia, id_sesion, id_aprendiz, documento_aprendiz, nombre_aprendiz, id_ambiente, nombre_ambiente, sede_ambiente, capacidad_ambiente, estado_asistencia, metodo_registro, soportes_excusas_concatenados)`

---

### Paso 1: Primera Forma Normal (`1FN`)
- **Regla aplicada:** Se separa el grupo repetido `soportes_excusas_concatenados` a la tabla `excusas_soporte(PK id_asistencia, PK num_secuencia, tipo_excusa, entidad_emisora, referencia_documento, fecha_emision, estado_revision)`.
- **Tabla `Asistencia_Sesion_1FN` con llave primaria simple `PK(id_asistencia)`:**

`Asistencia_Sesion_1FN (PK id_asistencia, id_sesion, tema_sesion, id_ambiente, nombre_ambiente, sede_ambiente, capacidad_ambiente, id_aprendiz, documento_aprendiz, nombre_aprendiz, estado_asistencia, metodo_registro, observacion, codigo_comprobante, fecha_hora_registro)`

---

### Paso 2: Segunda Forma Normal (`2FN`)
- Como la llave primaria de `Asistencia_Sesion_1FN` es **simple** (`id_asistencia`, una sola columna), no pueden existir dependencias parciales sobre una parte de la llave. La tabla ya cumple `2FN`, pero presenta **dependencias funcionales transitivas** graves:
- **Dependencias funcionales escritas en `2FN`:**
  1. `id_asistencia → id_sesion, id_aprendiz, estado_asistencia, metodo_registro, observacion, codigo_comprobante, fecha_hora_registro` *(Dependencia directa de la PK)*.
  2. `id_asistencia → id_aprendiz` y **`id_aprendiz → documento_aprendiz, nombre_aprendiz`** *(**Violación de 3FN — Dependencia Transitiva** a través de `id_aprendiz`)*.
  3. `id_asistencia → id_sesion` y **`id_sesion → tema_sesion, id_ambiente`** y **`id_ambiente → nombre_ambiente, sede_ambiente, capacidad_ambiente`** *(**Violación de 3FN — Doble Dependencia Transitiva** a través de `id_sesion` e `id_ambiente`)*.

---

### Paso 3: Tercera Forma Normal (`3FN` — Eliminación de todas las dependencias transitivas)
- **Regla aplicada:** Ningún atributo no primario puede depender de otro atributo no primario (`A → B → C`). Se separan los determinantes no clave en sus propias tablas normalizadas en `3FN`:

| Estado ANTES (en `2FN` con dependencia transitiva) | Estado DESPUÉS (en `3FN` sin dependencias transitivas) |
| :--- | :--- |
| `Asistencia_Sesion_2FN` repetía en cada asistencia el nombre del aprendiz, el tema de la sesión y el nombre/sede/capacidad del ambiente. | **1. Tabla `ambientes` (3FN):**<br>`PK(id_ambiente) → codigo_ambiente, nombre_ambiente, sede, capacidad`<br><br>**2. Tabla `usuarios` (3FN):**<br>`PK(id_usuario) → documento, correo, nombre_completo, password_hash, password_salt, rol, codigo_ficha, id_supervisor, activo`<br><br>**3. Tabla `sesiones_asistencia` (3FN):**<br>`PK(id_sesion) → codigo_sesion, token_qr_actual, codigo_ficha (FK), id_competencia (FK), id_ambiente (FK), id_instructor (FK), tema_sesion, estado_sesion, minutos_vigencia, fecha_apertura, fecha_expiracion`<br><br>**4. Tabla `asistencias` (3FN):**<br>`PK(id_asistencia) → id_sesion (FK), id_aprendiz (FK), id_registrado_por (FK), estado_asistencia, metodo_registro, observacion, codigo_comprobante, fecha_hora_registro` |

### Declaración sobre el modelo final:
El modelo lógico final de **9 tablas** queda **100 % en Tercera Forma Normal (`3FN`)**, sin ninguna dependencia parcial ni transitiva y sin desnormalizaciones.
