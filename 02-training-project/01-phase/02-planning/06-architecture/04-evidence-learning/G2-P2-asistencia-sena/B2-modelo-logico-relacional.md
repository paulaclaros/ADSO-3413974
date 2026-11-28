# B2. Modelo lógico relacional y cuadro de reglas de transformación

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama lógico en esta carpeta:**
  - Fuente editable Draw.io: [`B2-modelo-logico.drawio`](./B2-modelo-logico.drawio)
  - Imagen PNG: [`B2-modelo-logico.png`](./B2-modelo-logico.png)

---

## 1. Cuadro de reglas de transformación aplicadas (Conceptual → Lógico Relacional)

| # | Regla de Transformación Relacional | Elemento del Modelo Conceptual (`B1`) | Resultado en el Modelo Lógico Relacional (`B2`) |
| :---: | :--- | :--- | :--- |
| **R1** | **Entidad fuerte → Tabla propia** | `FICHA`, `COMPETENCIA`, `AMBIENTE`, `USUARIO`, `SESION_ASISTENCIA` | Se convierten en las tablas `fichas`, `competencias`, `ambientes`, `usuarios` y `sesiones_asistencia`, conservando su identificador como `PRIMARY KEY (PK)`. |
| **R2** | **Relación `1:N` → Llave foránea (`FK`) en el lado `N`** | - `FICHA (1) → (N) USUARIO`<br>- `FICHA (1) → (N) SESION_ASISTENCIA`<br>- `COMPETENCIA (1) → (N) SESION_ASISTENCIA`<br>- `AMBIENTE (1) → (N) SESION_ASISTENCIA`<br>- `USUARIO (1) → (N) SESION_ASISTENCIA` | - En `usuarios` se agrega `codigo_ficha (FK)`.<br>- En `sesiones_asistencia` se agregan `codigo_ficha (FK)`, `id_competencia (FK)`, `id_ambiente (FK)` e `id_instructor (FK)`. |
| **R3** | **Relación `N:M` → Tabla intermedia con `PK` / `FK` hacia ambas tablas** | - `FICHA (N) ↔ (M) COMPETENCIA`<br>- `SESION_ASISTENCIA (N) ↔ (M) USUARIO` | - Se crea la tabla intermedia `ficha_competencias` con llave primaria compuesta `PK(codigo_ficha, id_competencia)` donde ambas son `FK`.<br>- Se crea la tabla intermedia `asistencias` con `PK(id_asistencia)`, llaves foráneas `id_sesion (FK)` e `id_aprendiz (FK)` y restricción `UNIQUE(id_sesion, id_aprendiz)`. |
| **R4** | **Atributo multivaluado → Tabla aparte con `FK` hacia la entidad dueña** | Atributo multivaluado `{telefonos_contacto}` de `USUARIO` | Se crea la tabla **`telefonos_usuario`** con llave primaria compuesta `PK(id_usuario, numero_telefono)` donde `id_usuario` es `FK` hacia `usuarios(id_usuario) ON DELETE CASCADE`. |
| **R5** | **Entidad débil → Tabla con llave primaria compuesta que incluye la `PK` de la entidad fuerte** | Entidad débil `EXCUSA_SOPORTE` dependiente de `ASISTENCIA` | Se crea la tabla **`excusas_soporte`** con llave primaria compuesta `PK(id_asistencia, num_secuencia)` donde `id_asistencia` es `FK` hacia `asistencias(id_asistencia) ON DELETE CASCADE`. |
| **R6** | **Relación recursiva `1:N` → Llave foránea autorreferenciada en la misma tabla** | Relación recursiva `supervisa a` en `USUARIO` y auditoría manual en `ASISTENCIA` | En la tabla `usuarios` se incluye la columna `id_supervisor (FK)` que referencia a `usuarios(id_usuario) ON DELETE SET NULL`, y en `asistencias` la columna `id_registrado_por (FK)` hacia `usuarios(id_usuario)`. |

---

## 2. Esquema Relacional de las 9 Tablas (con `PK` y `FK` explícitas)

1. **`fichas`** (`PK: codigo_ficha`, `nombre_programa`, `nivel_formacion`, `jornada`, `estado_ficha`)
2. **`competencias`** (`PK: id_competencia`, `UK: codigo_norma`, `nombre_competencia`, `horas_norma`)
3. **`ficha_competencias`** (`PK, FK1: codigo_ficha → fichas`, `PK, FK2: id_competencia → competencias`, `trimestre_programado`, `horas_asignadas`, `estado_ejecucion`)
4. **`ambientes`** (`PK: id_ambiente`, `UK: codigo_ambiente`, `nombre_ambiente`, `sede`, `capacidad`)
5. **`usuarios`** (`PK: id_usuario`, `UK: documento`, `UK: correo`, `nombre_completo`, `password_hash`, `password_salt`, `rol`, `FK1: codigo_ficha → fichas`, `FK2: id_supervisor → usuarios`, `activo`, `fecha_creacion`)
6. **`telefonos_usuario`** (`PK, FK1: id_usuario → usuarios`, `PK: numero_telefono`, `tipo_telefono`, `es_principal`)
7. **`sesiones_asistencia`** (`PK: id_sesion`, `UK: codigo_sesion`, `UK: token_qr_actual`, `token_qr_anterior`, `segundos_rotacion_qr`, `FK1: codigo_ficha → fichas`, `FK2: id_competencia → competencias`, `FK3: id_ambiente → ambientes`, `FK4: id_instructor → usuarios`, `tema_sesion`, `estado_sesion`, `minutos_vigencia`, `fecha_apertura`, `fecha_expiracion`)
8. **`asistencias`** (`PK: id_asistencia`, `FK1: id_sesion → sesiones_asistencia`, `FK2: id_aprendiz → usuarios`, `FK3: id_registrado_por → usuarios`, `estado_asistencia`, `metodo_registro`, `observacion`, `UK: codigo_comprobante`, `fecha_hora_registro`, `UK_COMPUESTA(id_sesion, id_aprendiz)`)
9. **`excusas_soporte`** (`PK, FK1: id_asistencia → asistencias`, `PK: num_secuencia`, `tipo_excusa`, `entidad_emisora`, `referencia_documento`, `fecha_emision`, `estado_revision`)

---

## 3. Diagrama del Modelo Lógico Relacional (9 Tablas)

![Modelo Lógico Relacional](./B2-modelo-logico.png)
