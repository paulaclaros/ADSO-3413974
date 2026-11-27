# Modelo Entidad-Relación (MER) del sistema

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Archivo editable Draw.io: [`04-modelo-entidad-relacion.drawio`](./04-modelo-entidad-relacion.drawio)
  - Imagen PNG: [`04-modelo-entidad-relacion.png`](./04-modelo-entidad-relacion.png)

---

## 1. Cómo está hecho este MER (Lo que pide la rúbrica)

1. **Notación usada:** Usé **Notación Chen** (rectángulos para las entidades fuertes, rectángulos de borde doble para las entidades asociativas y la entidad débil, rombos para las relaciones y óvalos para los atributos con el identificador principal subrayado), que es el mismo formato que trabajé en las semanas 20 y 21 (`MER (2).png`, `mer1.drawio` y `mer 2.drawio`), indicando además en la tabla las cardinalidades `(1:N)`, `(N:M)` y si la participación es total (obligatoria) o parcial (opcional).
2. **8 entidades en total** (el mínimo que pide la guía son 6), cada una con su identificador principal (`PK`).
3. **Cómo resolvimos las relaciones Muchos a Muchos (`N:M`) con entidades asociativas:**
   - **Entre `SESION_ASISTENCIA` y `USUARIO` (Aprendiz):** En una sesión hay muchos aprendices y un aprendiz va a muchas sesiones. Para resolver esa relación `N:M` pusimos la entidad asociativa **`ASISTENCIA`**, que guarda la hora de registro, el estado (`PRESENTE`, `TARDANZA`, `AUSENTE`, `EXCUSADO`), el método (`QR` o `MANUAL`), la observación y el código de comprobante.
   - **Entre `FICHA` y `COMPETENCIA`:** Una ficha ve varias competencias y una competencia se dicta en varias fichas. Se resuelve con la entidad asociativa **`FICHA_COMPETENCIA`**, que guarda el trimestre programado, las horas asignadas y el estado.
4. **Entidad débil y relación recursiva:**
   - **Entidad débil (`EXCUSA_SOPORTE`):** Una excusa médica solo puede existir si está amarrada a un registro de `ASISTENCIA` (cuando el aprendiz faltó y presentó excusa). Por eso depende de `ASISTENCIA`.
   - **Relación recursiva en `USUARIO`:** Dentro de la misma entidad `USUARIO`, un usuario con rol instructor o coordinador supervisa o registra manualmente la asistencia de otro usuario con rol aprendiz.

---

## 2. Tabla de las 8 entidades y sus datos

| # | Nombre de la entidad | Tipo | Identificador (`PK`) | Atributos que guarda | Requisitos que apoya |
| :---: | :--- | :---: | :--- | :--- | :---: |
| 1 | **`FICHA`** | Fuerte | `codigo_ficha` | `nombre_programa`, `nivel_formacion`, `jornada`, `fecha_inicio`, `estado_ficha` | `RF-02`, `RF-06`, `RF-12` |
| 2 | **`COMPETENCIA`** | Fuerte | `id_competencia` | `codigo_norma`, `nombre_competencia`, `horas_norma` | `RF-02`, `RF-12` |
| 3 | **`FICHA_COMPETENCIA`** | **Asociativa** (`FICHA` ↔ `COMPETENCIA`) | `(codigo_ficha, id_competencia)` | `trimestre_programado`, `horas_asignadas`, `estado_ejecucion` | `RF-02`, `RF-12` |
| 4 | **`AMBIENTE`** | Fuerte | `id_ambiente` | `codigo_ambiente`, `nombre_ambiente`, `sede`, `capacidad` | `RF-02`, `RF-12` |
| 5 | **`USUARIO`** | Fuerte (con relación recursiva) | `id_usuario` | `documento`, `correo`, `nombre_completo`, `password_hash`, `password_salt`, `rol`, `activo`, `fecha_creacion` | `RF-01`, `RF-06`, `RF-12` |
| 6 | **`SESION_ASISTENCIA`** | Fuerte | `id_sesion` | `codigo_sesion`, `token_qr_actual`, `token_qr_anterior`, `segundos_rotacion_qr`, `tema_sesion`, `estado_sesion`, `minutos_vigencia`, `fecha_apertura`, `fecha_expiracion` | `RF-02`, `RF-03`, `RF-04`, `RF-05` |
| 7 | **`ASISTENCIA`** | **Asociativa** (`SESION_ASISTENCIA` ↔ `USUARIO`) | `id_asistencia` (con par único `id_sesion + id_aprendiz`) | `estado_asistencia`, `metodo_registro`, `observacion`, `codigo_comprobante`, `fecha_hora_registro` | `RF-05`, `RF-06`, `RF-07`, `RF-08`, `RF-10`, `RF-11` |
| 8 | **`EXCUSA_SOPORTE`** | **Débil** (depende de `ASISTENCIA`) | `(id_asistencia, num_secuencia)` | `tipo_excusa`, `entidad_emisora`, `referencia_documento`, `fecha_emision`, `estado_revision` | `RF-09` |

---

## 3. Cardinalidad y participación de cada relación

| Entidad 1 | Relación | Entidad 2 | Cardinalidad | Participación |
| :--- | :--- | :--- | :---: | :--- |
| `FICHA` | tiene matriculados | `USUARIO` (Aprendiz) | `1 : N` `(1,1) a (0,N)` | Todo aprendiz pertenece a una ficha; una ficha recién creada puede no tener aprendices aún. |
| `FICHA` | tiene programadas | `FICHA_COMPETENCIA` | `1 : N` `(1,1) a (1,N)` | Participación total: toda ficha tiene al menos una competencia asignada. |
| `COMPETENCIA` | se asigna en | `FICHA_COMPETENCIA` | `1 : N` `(1,1) a (0,N)` | Una competencia puede estar en varias fichas. |
| `FICHA` | tiene sesiones de clase | `SESION_ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda sesión pertenece obligatoriamente a una ficha. |
| `COMPETENCIA` | se dicta en | `SESION_ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda sesión evalúa una competencia. |
| `AMBIENTE` | se usa para | `SESION_ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda sesión se dicta en un ambiente (salón). |
| `USUARIO` (Instructor) | dirige | `SESION_ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda sesión es abierta por un instructor. |
| `SESION_ASISTENCIA` | recibe registros de | `ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda asistencia corresponde obligatoriamente a una sesión. |
| `USUARIO` (Aprendiz) | registra | `ASISTENCIA` | `1 : N` `(1,1) a (0,N)` | Toda asistencia pertenece a un aprendiz. |
| `ASISTENCIA` | se respalda con | `EXCUSA_SOPORTE` (Débil) | `1 : N` `(1,1) a (0,N)` | **Total en la entidad débil** (la excusa no existe sin su registro de asistencia) y parcial en asistencia (solo cuando es `EXCUSADO`). |

---

## 4. Diagrama del Modelo Entidad-Relación (MER)

![Modelo Entidad-Relación](./04-modelo-entidad-relacion.png)
