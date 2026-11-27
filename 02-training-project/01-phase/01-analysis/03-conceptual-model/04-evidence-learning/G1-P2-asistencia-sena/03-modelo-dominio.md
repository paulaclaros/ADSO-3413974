# Modelo de Dominio (Conceptos del negocio)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Archivo editable Draw.io: [`03-modelo-dominio.drawio`](./03-modelo-dominio.drawio)
  - Imagen PNG: [`03-modelo-dominio.png`](./03-modelo-dominio.png)

> **Por qué este modelo es de Dominio y no un Diagrama de Clases de programación:**
> Aquí solo mostramos los conceptos reales del SENA y los datos propios de cada uno. **No lleva métodos (funciones de código) ni llaves foráneas (`id_...`)**, tal como pide la guía para la fase de análisis.

---

## 1. Clases conceptuales del negocio (10 clases)

La guía pide mínimo 8 clases conceptuales y que al menos 5 tengan 2 o más atributos. Aquí están las 10 clases de nuestro proyecto (todas con 2 o más atributos propios):

| # | Clase conceptual | Qué representa en el SENA | Atributos del negocio (sin llaves foráneas ni métodos) |
| :---: | :--- | :--- | :--- |
| 1 | **`UsuarioInstitucional`** | Cualquier persona registrada en el sistema (clase general). | `numeroDocumento`, `nombreCompleto`, `correoInstitucional`, `estadoCuenta`, `fechaVinculacion` |
| 2 | **`Instructor`** | El profesor que dicta la competencia y toma la asistencia (hereda de `UsuarioInstitucional`). | `especialidadTecnica`, `tipoVinculacion`, `centroFormacion` |
| 3 | **`Aprendiz`** | El estudiante matriculado en una ficha que asiste a clase (hereda de `UsuarioInstitucional`). | `etapaFormacion`, `jornadaAsignada`, `nivelRiesgoDesercion` |
| 4 | **`CoordinadorAcademico`** | El encargado de supervisar fichas, horarios y alertas de inasistencia (hereda de `UsuarioInstitucional`). | `areaCoordinacion`, `resolucionAsignacion` |
| 5 | **`FichaCaracterizacion`** | El grupo o curso de formación (por ejemplo, la ficha 3413974 de ADSO). | `codigoFicha`, `nombrePrograma`, `nivelFormacion`, `jornada`, `fechaInicioLectiva`, `fechaFinLectiva` |
| 6 | **`Competencia`** | La materia o competencia técnica del programa que se está evaluando. | `codigoNorma`, `denominacionCompetencia`, `duracionHorasEstimadas` |
| 7 | **`AmbienteFormacion`** | El salón o laboratorio donde se realiza la clase (por ejemplo, Ambiente 301). | `codigoAmbiente`, `nombreAmbiente`, `capacidadAprendices`, `sedeCentro` |
| 8 | **`SesionAsistencia`** | La clase que abre el instructor en una fecha para tomar asistencia con código QR. | `codigoSesion`, `fechaJornada`, `temaClase`, `estadoSesion`, `minutosVigencia`, `tokenQrActual`, `intervaloRotacionSegundos` |
| 9 | **`RegistroAsistencia`** | **Clase de asociación** entre `SesionAsistencia` y `Aprendiz` (guarda los datos de la asistencia de ese aprendiz en esa clase). | `fechaHoraMarcacion`, `estadoAsistencia`, `metodoCaptura`, `observacionAuditoria`, `codigoComprobante` |
| 10 | **`ExcusaInasistencia`** | El soporte médico o permiso que respalda una falta cuando el aprendiz queda como `EXCUSADO`. | `tipoExcusa`, `entidadEmisora`, `fechaExpedicion`, `referenciaSoporte`, `estadoValidacion` |

---

## 2. Diagrama del Modelo de Dominio y explicación de sus relaciones

![Modelo de Dominio](./03-modelo-dominio.png)

### Explicación sencilla de las relaciones importantes:
1. **Herencia (Generalización):** `Instructor`, `Aprendiz` y `CoordinadorAcademico` heredan de `UsuarioInstitucional` porque los tres son personas del SENA que tienen documento, nombre, correo y cuenta activa, pero cada uno cumple un papel distinto en la asistencia.
2. **Clase de asociación (`RegistroAsistencia`):** Un `Aprendiz` asiste a muchas `SesionAsistencia`, y en una `SesionAsistencia` participan muchos `Aprendiz` (`0..*` a `1..*`). Como el hecho de asistir tiene datos propios que no son solo del aprendiz ni solo de la sesión (la hora exacta en que marcó, si llegó `PRESENTE` o con `TARDANZA`, si fue por `QR` o `MANUAL` y el número de comprobante `REC-*`), se coloca `RegistroAsistencia` como clase de asociación en la mitad.
