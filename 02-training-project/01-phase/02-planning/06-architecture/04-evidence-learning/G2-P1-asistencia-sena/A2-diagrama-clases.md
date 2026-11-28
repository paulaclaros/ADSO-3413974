# A2. Diagrama de clases de diseño orientado a objetos

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Fuente editable Draw.io: [`A2-diagrama-clases.drawio`](./A2-diagrama-clases.drawio)
  - Imagen PNG: [`A2-diagrama-clases.png`](./A2-diagrama-clases.png)

---

## 1. Buenas prácticas de POO aplicadas (Alta cohesión y separación de responsabilidades)

Para cumplir con la regla de responsabilidades de la rúbrica, **ninguna clase mezcla áreas distintas** (la lógica de negocio de sesiones y asistencias está separada de la generación de reportes y de la validación por estrategia; la interfaz web y la persistencia SQL están desacopladas).

- **Cantidad de clases e interfaces:** **11 elementos** (1 clase abstracta padre, 3 subclases de rol, 5 clases de entidad/negocio, 1 interfaz de patrón *Strategy* con 2 clases concretas que la implementan).
- **Herencia y polimorfismo:**
  - **Herencia («es un»):** `Instructor`, `Aprendiz` y `CoordinadorAcademico` heredan de la clase abstracta `Usuario`.
  - **Interfaz con 2 implementaciones (Polimorfismo):** La interfaz `IEstrategiaRegistroAsistencia` define el método `+procesarRegistro(sesion: SesionAsistencia, aprendiz: Aprendiz, datos: Map): RegistroAsistencia`, implementado de forma polimórfica por `EstrategiaRegistroQR` y `EstrategiaRegistroManual`.
- **Composición y agregación («es parte de»):**
  - **Composición (`*--`):** `SesionAsistencia` compone a `GeneradorTokenQR` (`1` a `1`, el generador de tokens de esa sesión no existe sin la sesión) y `RegistroAsistencia` compone a `ExcusaSoporte` (`1` a `0..1`, el soporte de excusa es parte existencial de ese registro de asistencia).
  - **Agregación (`o--`):** `FichaCaracterizacion` agrega a `Aprendiz` (`1` a `1..*`) y a `Competencia` (`1..*` a `1..*`).

---

## 2. Especificación de clases, atributos tipados, métodos y trazabilidad al SRS

| # | Clase / Interfaz | Atributos con visibilidad y tipo | Métodos con visibilidad, parámetros y retorno | Requisitos que atiende |
| :---: | :--- | :--- | :--- | :---: |
| 1 | **`Usuario`** *(Abstracta)* | `# idUsuario: int`<br>`# documento: String`<br>`# correo: String`<br>`# nombreCompleto: String`<br>`- passwordHash: String`<br>`- passwordSalt: String`<br>`# activo: boolean` | `+ autenticar(credencial: String, clave: String): boolean`<br>`+ cambiarPassword(nuevaClave: String): void`<br>`+ estaActivo(): boolean` | `RF-01`, `RF-12`, `RNF-01` |
| 2 | **`Instructor`** *(hereda de `Usuario`)* | `- especialidad: String`<br>`- tipoVinculacion: String` | `+ abrirSesion(ficha: FichaCaracterizacion, comp: Competencia, min: int): SesionAsistencia`<br>`+ cerrarSesion(sesion: SesionAsistencia): void`<br>`+ corregirAsistencia(sesion: SesionAsistencia, apr: Aprendiz, estado: String, obs: String): RegistroAsistencia` | `RF-02`, `RF-04`, `RF-08` |
| 3 | **`Aprendiz`** *(hereda de `Usuario`)* | `- codigoFicha: String`<br>`- etapaFormacion: String`<br>`- nivelRiesgo: String` | `+ escanearQR(tokenQr: String): String`<br>`+ confirmarAsistenciaQR(ticket: String, clave: String): ComprobanteDigital`<br>`+ calcularPorcentajeFaltas(totalSesiones: int, fallas: int): double` | `RF-05`, `RF-06`, `RF-10` |
| 4 | **`CoordinadorAcademico`** *(hereda de `Usuario`)* | `- areaCoordinacion: String` | `+ gestionarFicha(ficha: FichaCaracterizacion): void`<br>`+ matricularAprendiz(apr: Aprendiz, ficha: FichaCaracterizacion): void`<br>`+ auditarRiesgoDesercion(codigoFicha: String): List<Aprendiz>` | `RF-10`, `RF-12` |
| 5 | **`FichaCaracterizacion`** | `- codigoFicha: String`<br>`- nombrePrograma: String`<br>`- jornada: String`<br>`- estadoFicha: String` | `+ agregarAprendiz(apr: Aprendiz): void`<br>`+ perteneceAprendiz(idAprendiz: int): boolean`<br>`+ listarAprendicesActivos(): List<Aprendiz>` | `RF-02`, `RF-06`, `RF-12` |
| 6 | **`Competencia`** | `- idCompetencia: int`<br>`- codigoNorma: String`<br>`- nombreCompetencia: String`<br>`- horasNorma: int` | `+ validarHorasAsignadas(horas: int): boolean`<br>`+ obtenerResumenNorma(): String` | `RF-02`, `RF-12` |
| 7 | **`SesionAsistencia`** | `- idSesion: int`<br>`- codigoSesion: String`<br>`- temaClase: String`<br>`- estadoSesion: String`<br>`- minutosVigencia: int`<br>`- fechaApertura: DateTime`<br>`- fechaExpiracion: DateTime` | `+ estaVigente(fechaActual: DateTime): boolean`<br>`+ tieneAsistenciaPrevia(idAprendiz: int): boolean`<br>`+ registrarAsistencia(estrategia: IEstrategiaRegistroAsistencia, apr: Aprendiz, datos: Map): RegistroAsistencia`<br>`+ marcarAusentesPendientes(): int` | `RF-02`, `RF-03`, `RF-04`, `RF-06` |
| 8 | **`GeneradorTokenQR`** *(compuesta en `SesionAsistencia`)* | `- tokenActual: String`<br>`- tokenAnterior: String`<br>`- segundosRotacion: int`<br>`- contadorRotaciones: int` | `+ generarNuevoToken(): String`<br>`+ validarToken(tokenRecibido: String): boolean`<br>`+ emitirTicketReserva(idSesion: int): String` | `RF-03`, `RF-05`, `RNF-02` |
| 9 | **`RegistroAsistencia`** | `- idAsistencia: int`<br>`- estadoAsistencia: String`<br>`- metodoRegistro: String`<br>`- observacion: String`<br>`- codigoComprobante: String`<br>`- fechaHoraRegistro: DateTime` | `+ generarComprobanteDigital(): String`<br>`+ actualizarEstadoManual(nuevoEstado: String, obs: String, idAutor: int): void`<br>`+ adjuntarExcusa(excusa: ExcusaSoporte): void` | `RF-05`, `RF-07`, `RF-08`, `RF-09` |
| 10 | **`ExcusaSoporte`** *(compuesta en `RegistroAsistencia`)* | `- numSecuencia: int`<br>`- tipoExcusa: String`<br>`- entidadEmisora: String`<br>`- referenciaDocumento: String`<br>`- fechaEmision: Date` | `+ validarSoporteCompleto(): boolean`<br>`+ obtenerResumenSoporte(): String` | `RF-09` |
| 11 | **`«interface» IEstrategiaRegistroAsistencia`** *(implementada por `EstrategiaRegistroQR` y `EstrategiaRegistroManual`)* | *(Interfaz polimórfica del patrón Strategy)* | `+ validarReglas(sesion: SesionAsistencia, apr: Aprendiz, datos: Map): boolean`<br>`+ procesarRegistro(sesion: SesionAsistencia, apr: Aprendiz, datos: Map): RegistroAsistencia` | `RF-05`, `RF-06`, `RF-08` |
| 12 | **`ExportadorReporteAsistencia`** | `- formatoSalida: String`<br>`- separadorCsv: char` | `+ filtrarHistorial(codigoFicha: String, estado: String, metodo: String): List<RegistroAsistencia>`<br>`+ exportarExcel(registros: List<RegistroAsistencia>): File`<br>`+ exportarCsv(registros: List<RegistroAsistencia>): File` | `RF-10`, `RF-11` |

---

## 3. Visualización del Diagrama de Clases UML

![Diagrama de Clases](./A2-diagrama-clases.png)
