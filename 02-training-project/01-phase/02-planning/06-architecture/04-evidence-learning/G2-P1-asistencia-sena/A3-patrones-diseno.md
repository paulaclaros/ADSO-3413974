# A3. Patrones de diseño GoF aplicados en la solución

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Diagrama donde se reflejan:** [`A2-diagrama-clases.png`](./A2-diagrama-clases.png) y [`A2-diagrama-clases.drawio`](./A2-diagrama-clases.drawio)

---

## 1. Patrón GoF #1: **Strategy (Estrategia)** — *Patrón de Comportamiento*

| Aspecto exigido por la rúbrica | Aplicación concreta en el Sistema de Toma de Asistencia SENA |
| :--- | :--- |
| **1. Problema concreto de nuestro caso** | En el SENA existen dos formas muy distintas de registrar la asistencia en una misma clase (`SesionAsistencia`):<br>1. **Por escaneo de código QR (`RF-05`, `RF-06`):** Exige verificar que el token QR o el `scan_ticket` de 2 minutos no haya expirado, que la sesión siga en estado `ACTIVA`, que el aprendiz no tenga ya un registro previo y calcular si entró puntual (`PRESENTE`) o después de los minutos de tolerancia (`TARDANZA`).<br>2. **Por contingencia o corrección manual del instructor (`RF-08`, `RF-09`):** No pide token QR y sí permite modificar un registro previo o actuar después del cierre del QR, pero exige validar que quien ejecuta la acción tenga rol `Instructor`, que la observación de auditoría no esté vacía y, si el estado es `EXCUSADO`, que incluya los datos de `ExcusaSoporte`.<br>Si metiéramos todo eso con bloques `if (metodo == 'QR') ... else if (metodo == 'MANUAL') ...` dentro de `SesionAsistencia`, la clase quedaría gigante, difícil de probar y se rompería cada vez que el SENA agregue un nuevo método de captura. |
| **2. Por qué elegimos el patrón Strategy** | Porque el patrón **Strategy** permite encapsular cada algoritmo de validación y registro de asistencia en su propia clase separada bajo una interfaz común, permitiendo que `SesionAsistencia` delegue el registro de forma polimórfica sin conocer los detalles internos de cada método. |
| **3. Qué clases del diagrama lo implementan** | - **Contexto:** `SesionAsistencia` (invoca `estrategia.procesarRegistro(this, aprendiz, datos)`).<br>- **Interfaz de Estrategia (`«interface»`):** `IEstrategiaRegistroAsistencia` con los métodos `+validarReglas(...)` y `+procesarRegistro(...)`.<br>- **Estrategia Concreta 1:** `EstrategiaRegistroQR` (verifica vigencia del QR/`scan_ticket` en `GeneradorTokenQR`, valida pertenencia a `FichaCaracterizacion` y unicidad).<br>- **Estrategia Concreta 2:** `EstrategiaRegistroManual` (verifica permisos del `Instructor`, exige observación no vacía y valida `ExcusaSoporte` cuando el estado es `EXCUSADO`). |
| **4. Qué mejora aporta en mantenibilidad y codificación** | Cumple el principio **Abierto/Cerrado (OCP)**: si en una versión futura el SENA decide habilitar una tercera modalidad (por ejemplo, registro por tarjeta o carnet NFC), solo se crea la clase `EstrategiaRegistroNFC` implementando `IEstrategiaRegistroAsistencia` sin modificar ni una sola línea de `SesionAsistencia` ni de las estrategias QR y Manual existentes. |

---

## 2. Patrón GoF #2: **Factory Method (Método de Fábrica)** — *Patrón Creacional*

| Aspecto exigido por la rúbrica | Aplicación concreta en el Sistema de Toma de Asistencia SENA |
| :--- | :--- |
| **1. Problema concreto de nuestro caso** | En el módulo de historial y reportes (`RF-10`, `RF-11`), el instructor y el coordinador necesitan exportar la tabla de asistencias filtradas en distintos formatos de archivo institucional: **Excel formateado (`.xls`)** con tabla estilizada, bordes y colores por estado (`PRESENTE`, `TARDANZA`, `AUSENTE`, `EXCUSADO`), y **valores separados por punto y coma (`.csv`)** para cruce plano de datos. Si el controlador o la clase de consulta construyera directamente los encabezados MIME, las filas XML/HTML de Excel y las cadenas CSV mezcladas en un solo método, habría duplicación de código y alto acoplamiento con el formato del archivo. |
| **2. Por qué elegimos el patrón Factory Method** | Porque **Factory Method** define una estructura base para preparar los datos del reporte de asistencia y delega a subclases especializadas la creación e instanciación del documento exportable concreto (`.xls` o `.csv`) según el formato solicitado por el usuario. |
| **3. Qué clases del diagrama lo implementan** | - **Creador / Clase Base:** `ExportadorReporteAsistencia` (define el método fábrica `+crearDocumentoReporte(registros: List<RegistroAsistencia>): ArchivoReporte` y la lógica común de filtrado `+filtrarHistorial(...)`).<br>- **Creadores Concretos:** `ExportadorExcelSena` (construye el documento `.xls` con diseño institucional SENA y semáforo de deserción) y `ExportadorCsvPlano` (construye el archivo `.csv` delimitado por `;` con codificación UTF-8 BOM). |
| **4. Qué mejora aporta en mantenibilidad y codificación** | Aísla la lógica de construcción de cada formato de archivo (**Alta Cohesión** y **Responsabilidad Única - SRP**). Si mañana coordinación académica pide exportar también en formato `.pdf` o `.json` para Sofía Plus, basta con agregar la subclase `ExportadorPdfSena` sin alterar la lógica de filtrado de asistencias ni los exportadores actuales. |
