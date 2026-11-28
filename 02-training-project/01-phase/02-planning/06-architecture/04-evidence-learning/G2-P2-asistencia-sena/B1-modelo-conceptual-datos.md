# B1. Modelo conceptual de datos ajustado al motor relacional

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Fuente editable Draw.io: [`B1-modelo-conceptual.drawio`](./B1-modelo-conceptual.drawio)
  - Imagen PNG: [`B1-modelo-conceptual.png`](./B1-modelo-conceptual.png)

---

## 1. Justificación del tipo de base de datos y ajuste frente a la Guía 1

- **Tipo de base de datos seleccionado:** **Base de Datos Relacional SQL** (implementada en SQLite 3 / compatible con PostgreSQL).
- **Por qué se eligió relacional para este modelo conceptual:**
  1. Nuestro dominio tiene **reglas de integridad referencial estrictas** entre fichas, competencias, ambientes, usuarios, sesiones, asistencias y excusas que requieren llaves primarias (`PK`), llaves foráneas (`FK`) y acciones referenciales (`ON DELETE CASCADE / RESTRICT / SET NULL`).
  2. La regla central del negocio (`RF-06`, `RNF-03`: *un aprendiz solo puede registrar una asistencia por sesión de clase*) exige una restricción única compuesta **`UNIQUE(id_sesion, id_aprendiz)`** con soporte transaccional ACID.
- **Qué ajustamos respecto al MER de la Guía 1:**
  - Formalizamos el **atributo multivaluado `telefonos_contacto`** de la entidad `USUARIO` para demostrar su regla de transformación a la novena tabla independiente (`telefonos_usuario`) en el modelo lógico (`B2`).
  - Precisamos las cardinalidades mínimas y máximas `(mín, máx)` y el verbo activo en cada relación.

---

## 2. Entidades, atributos, identificadores y trazabilidad a requisitos (8 Entidades Conceptuales)

| # | Entidad Conceptual | Identificador (`PK`) | Atributos | Tipo de Entidad | Requisito(s) que soporta |
| :---: | :--- | :---: | :--- | :---: | :---: |
| 1 | **`FICHA`** | `codigo_ficha` | `nombre_programa`, `nivel_formacion`, `jornada`, `estado_ficha` | Fuerte | `RF-02`, `RF-06`, `RF-12` |
| 2 | **`COMPETENCIA`** | `id_competencia` | `codigo_norma`, `nombre_competencia`, `horas_norma` | Fuerte | `RF-02`, `RF-12` |
| 3 | **`FICHA_COMPETENCIA`** | `(codigo_ficha, id_competencia)` | `trimestre_programado`, `horas_asignadas`, `estado_ejecucion` | Asociativa (`N:M`) | `RF-02`, `RF-12` |
| 4 | **`AMBIENTE`** | `id_ambiente` | `codigo_ambiente`, `nombre_ambiente`, `sede`, `capacidad` | Fuerte | `RF-02`, `RF-12` |
| 5 | **`USUARIO`** | `id_usuario` | `documento`, `correo`, `nombre_completo`, `password_hash`, `password_salt`, `rol`, `activo`, `{telefonos_contacto}` *(multivaluado)* | Fuerte + Recursiva | `RF-01`, `RF-06`, `RF-12` |
| 6 | **`SESION_ASISTENCIA`** | `id_sesion` | `codigo_sesion`, `token_qr_actual`, `token_qr_anterior`, `segundos_rotacion_qr`, `tema_sesion`, `estado_sesion`, `minutos_vigencia`, `fecha_apertura`, `fecha_expiracion` | Fuerte | `RF-02`, `RF-03`, `RF-04`, `RF-05` |
| 7 | **`ASISTENCIA`** | `id_asistencia` | `estado_asistencia`, `metodo_registro`, `observacion`, `codigo_comprobante`, `fecha_hora_registro` | Asociativa (`N:M`) | `RF-05`, `RF-06`, `RF-07`, `RF-08`, `RF-10`, `RF-11` |
| 8 | **`EXCUSA_SOPORTE`** | `(id_asistencia, num_secuencia)` | `tipo_excusa`, `entidad_emisora`, `referencia_documento`, `fecha_emision`, `estado_revision` | Débil | `RF-09` |

---

## 3. Relaciones con verbo y cardinalidades mínima y máxima

| Entidad Origen | Verbo de la relación | Entidad Destino | Tipo | Cardinalidad `(Origen → Destino)` |
| :--- | :--- | :--- | :---: | :---: |
| `FICHA` | **matricula a** | `USUARIO` | `1 : N` | `(0,1)` a `(0,N)` |
| `FICHA` | **desarrolla** | `COMPETENCIA` *(vía `FICHA_COMPETENCIA`)* | `N : M` | `(1,N)` a `(0,N)` |
| `FICHA` | **convoca a** | `SESION_ASISTENCIA` | `1 : N` | `(1,1)` a `(0,N)` |
| `COMPETENCIA` | **se evalúa en** | `SESION_ASISTENCIA` | `1 : N` | `(1,1)` a `(0,N)` |
| `AMBIENTE` | **aloja a** | `SESION_ASISTENCIA` | `1 : N` | `(1,1)` a `(0,N)` |
| `USUARIO` (Instructor) | **dirige** | `SESION_ASISTENCIA` | `1 : N` | `(1,1)` a `(0,N)` |
| `SESION_ASISTENCIA` | **registra participación de** | `USUARIO` *(vía `ASISTENCIA`)* | `N : M` | `(0,N)` a `(0,N)` |
| `USUARIO` (Supervisor) | **supervisa a** *(recursiva)* | `USUARIO` (Aprendiz) | `1 : N` | `(0,1)` a `(0,N)` |
| `ASISTENCIA` | **se respalda con** | `EXCUSA_SOPORTE` *(débil)* | `1 : N` | `(1,1)` a `(0,N)` |

![Modelo Conceptual](./B1-modelo-conceptual.png)
