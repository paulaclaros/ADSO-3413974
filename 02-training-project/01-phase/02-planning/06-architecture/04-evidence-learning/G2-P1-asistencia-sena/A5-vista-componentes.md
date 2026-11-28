# A5. Vista de componentes del software

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Fuente editable Draw.io: [`A5-vista-componentes.drawio`](./A5-vista-componentes.drawio)
  - Imagen PNG: [`A5-vista-componentes.png`](./A5-vista-componentes.png)

---

## 1. Especificación de los 6 componentes, interfaces y mapeo a clases y requisitos

Cada componente declara sus **interfaces provistas** (lo que ofrece a otros componentes), sus **interfaces requeridas** (lo que consume), las **clases del diagrama A2 que agrupa** y los **requisitos funcionales que atiende**:

| # | Componente | Interfaces Provistas (Ofrece) | Interfaces Requeridas (Consume) | Clases que agrupa (del Diagrama A2) | Requisitos que atiende |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **1** | **`CompInterfazWebUI`** *(Frontend Web / Móvil)* | *(Componente cliente de presentación)* | `IAuthAPI`, `ISesionesQrAPI`, `IAsistenciaAPI`, `IReportesAPI`, `ICatalogoAPI` | Vistas HTML5/JS del Instructor y Portal Móvil del Aprendiz | `RF-01` a `RF-12`, `RNF-05`, `RNF-06` |
| **2** | **`CompAutenticacionSeguridad`** | `IAuthAPI` (login/logout HTTP)<br>`IValidadorSesion` (verificación interna de tokens y roles) | `IRepositorioUsuarios` (de `CompPersistenciaSQL`) | `Usuario`, `Instructor`, `Aprendiz`, `CoordinadorAcademico` | `RF-01`, `RNF-01`, `RNF-06` |
| **3** | **`CompGestionSesionesQR`** | `ISesionesQrAPI` (apertura, cierre y rotación QR)<br>`IVerificadorTokenQR` (consulta de vigencia de QR y `scan_ticket`) | `IValidadorSesion`, `IRepositorioSesiones` | `SesionAsistencia`, `GeneradorTokenQR` | `RF-02`, `RF-03`, `RF-04`, `RF-05`, `RNF-02` |
| **4** | **`CompMotorAsistencia`** | `IAsistenciaAPI` (registro por QR, registro manual y excusas) | `IValidadorSesion`, `IVerificadorTokenQR`, `IConsultaCatalogo`, `IRepositorioAsistencias` | `RegistroAsistencia`, `ExcusaSoporte`, `IEstrategiaRegistroAsistencia`, `EstrategiaRegistroQR`, `EstrategiaRegistroManual` | `RF-05`, `RF-06`, `RF-07`, `RF-08`, `RF-09`, `RNF-03` |
| **5** | **`CompReportesAlertas`** | `IReportesAPI` (consulta de historial, cálculo de deserción y exportación `.xls`/`.csv`) | `IValidadorSesion`, `IRepositorioAsistencias`, `IConsultaCatalogo` | `ExportadorReporteAsistencia`, `ExportadorExcelSena`, `ExportadorCsvPlano` | `RF-10`, `RF-11` |
| **6** | **`CompCatalogoAcademico`** | `ICatalogoAPI` (ABM de usuarios, fichas, competencias y ambientes)<br>`IConsultaCatalogo` (verificación de pertenencia a ficha) | `IValidadorSesion`, `IRepositorioCatalogos`, `IRepositorioUsuarios` | `FichaCaracterizacion`, `Competencia`, `AmbienteFormacion` | `RF-06`, `RF-12` |
| **7** | **`CompPersistenciaSQL`** | `IRepositorioUsuarios`, `IRepositorioSesiones`, `IRepositorioAsistencias`, `IRepositorioCatalogos` | Driver nativo del motor SQL (`node:sqlite` / SQL estándar) | Adaptadores DAO / Repositorio relacional | Todos (`RF-01` a `RF-12`, `RNF-03`, `RNF-04`) |

---

## 2. Diagrama de la Vista de Componentes UML

![Vista de Componentes](./A5-vista-componentes.png)
