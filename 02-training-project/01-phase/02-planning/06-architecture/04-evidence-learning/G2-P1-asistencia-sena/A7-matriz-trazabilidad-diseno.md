# A7. Matriz de trazabilidad Análisis → Diseño (Cobertura: 100 %)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA

---

## 1. Trazabilidad del 100 % de los Requisitos Funcionales hacia Clases, Patrones y Componentes

Esta matriz demuestra que **el 100 % de los Requisitos Funcionales (`RF-01` al `RF-12`)** está cubierto en el diseño y que **ninguna de las 12 clases/interfaces del Diagrama de Clases (`A2`) queda huérfana sin requisito**:

| ID Requisito | Descripción resumida del Requisito Funcional | Caso de Uso de origen (`G1-P1`) | Clase(s) de Diseño que lo implementan (`A2`) | Patrón GoF asociado (`A3`) | Componente(s) de Arquitectura (`A5`) | Tabla(s) del Modelo Lógico (`G2-P2 / B2`) |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| **RF-01** | Autenticación institucional por documento/correo y verificación de cuenta activa | `CU-01 · Autenticar usuario` | `Usuario`, `Instructor`, `Aprendiz`, `CoordinadorAcademico` | — | `CompAutenticacionSeguridad`, `CompInterfazWebUI`, `CompPersistenciaSQL` | `usuarios` |
| **RF-02** | Apertura de sesión de asistencia por ficha, competencia, ambiente y duración | `CU-02 · Gestionar sesiones de asistencia` | `Instructor`, `SesionAsistencia`, `FichaCaracterizacion`, `Competencia`, `AmbienteFormacion` | — | `CompGestionSesionesQR`, `CompCatalogoAcademico`, `CompPersistenciaSQL` | `sesiones_asistencia`, `fichas`, `competencias`, `ficha_competencias`, `ambientes` |
| **RF-03** | Generación y rotación cada 20 s del código QR dinámico antifraude | `CU-03 · Generar código QR dinámico` | `SesionAsistencia`, `GeneradorTokenQR` | — | `CompGestionSesionesQR`, `CompInterfazWebUI` | `sesiones_asistencia` |
| **RF-04** | Cierre manual o automático de sesión y marcación de ausencias pendientes | `CU-02 · Gestionar sesiones de asistencia` | `Instructor`, `SesionAsistencia`, `RegistroAsistencia` | — | `CompGestionSesionesQR`, `CompMotorAsistencia`, `CompPersistenciaSQL` | `sesiones_asistencia`, `asistencias` |
| **RF-05** | Escaneo móvil del código QR con reserva temporal de 2 minutos (`scan_ticket`) | `CU-04 · Registrar asistencia por código QR` | `Aprendiz`, `GeneradorTokenQR`, `SesionAsistencia`, `IEstrategiaRegistroAsistencia`, `EstrategiaRegistroQR` | **Strategy** (`EstrategiaRegistroQR`) | `CompGestionSesionesQR`, `CompMotorAsistencia`, `CompInterfazWebUI` | `sesiones_asistencia`, `asistencias` |
| **RF-06** | Validación obligatoria de sesión activa, pertenencia a ficha y bloqueo de duplicados | `CU-05 · Validar pertenencia y unicidad de asistencia` | `FichaCaracterizacion`, `SesionAsistencia`, `IEstrategiaRegistroAsistencia`, `EstrategiaRegistroQR` | **Strategy** (`EstrategiaRegistroQR`) | `CompMotorAsistencia`, `CompCatalogoAcademico`, `CompPersistenciaSQL` | `fichas`, `usuarios`, `sesiones_asistencia`, `asistencias` |
| **RF-07** | Emisión del comprobante digital verificable (`REC-3413974-XXXX`) | `CU-06 · Emitir comprobante digital de asistencia` | `RegistroAsistencia`, `Aprendiz` | **Strategy** | `CompMotorAsistencia`, `CompInterfazWebUI`, `CompPersistenciaSQL` | `asistencias` |
| **RF-08** | Registro o corrección manual de asistencia por el instructor con observación auditable | `CU-07 · Registrar o corregir asistencia manualmente` | `Instructor`, `SesionAsistencia`, `RegistroAsistencia`, `IEstrategiaRegistroAsistencia`, `EstrategiaRegistroManual` | **Strategy** (`EstrategiaRegistroManual`) | `CompMotorAsistencia`, `CompInterfazWebUI`, `CompPersistenciaSQL` | `asistencias`, `usuarios` |
| **RF-09** | Justificación de inasistencia en estado `EXCUSADO` con referencia de soporte | `CU-08 · Justificar inasistencia con soporte` | `RegistroAsistencia`, `ExcusaSoporte`, `EstrategiaRegistroManual` | **Strategy** (`EstrategiaRegistroManual`) | `CompMotorAsistencia`, `CompPersistenciaSQL` | `excusas_soporte`, `asistencias` |
| **RF-10** | Consulta de historial con filtros combinados y cálculo de riesgo de deserción | `CU-09 · Consultar historial y alertas de deserción` | `Aprendiz`, `CoordinadorAcademico`, `ExportadorReporteAsistencia`, `RegistroAsistencia` | **Factory Method** | `CompReportesAlertas`, `CompInterfazWebUI`, `CompPersistenciaSQL` | `asistencias`, `sesiones_asistencia`, `usuarios`, `fichas` |
| **RF-11** | Exportación de reportes consolidados a formatos Excel (`.xls`) y `.csv` | `CU-10 · Exportar reporte consolidado de asistencia` | `ExportadorReporteAsistencia`, `ExportadorExcelSena`, `ExportadorCsvPlano` | **Factory Method** (`ExportadorExcelSena`, `ExportadorCsvPlano`) | `CompReportesAlertas`, `CompInterfazWebUI` | `asistencias`, `sesiones_asistencia`, `usuarios`, `fichas` |
| **RF-12** | Administración del catálogo de usuarios, fichas, competencias y ambientes | `CU-11 · Administrar catálogo de usuarios y fichas` | `CoordinadorAcademico`, `Usuario`, `FichaCaracterizacion`, `Competencia`, `AmbienteFormacion` | — | `CompCatalogoAcademico`, `CompAutenticacionSeguridad`, `CompPersistenciaSQL` | `usuarios`, `telefonos_usuario`, `fichas`, `competencias`, `ficha_competencias`, `ambientes` |

---

## 2. Verificación de cobertura inversa (Clases → Requisitos)

- **Requisitos Funcionales cubiertos:** `12 de 12` (**100 %**).
- **Clases del diagrama A2 con requisito asignado:** `100 %` (todas las clases e interfaces de `A2` aparecen trazadas en la cuarta columna de la matriz superior; 0 clases huérfanas).
