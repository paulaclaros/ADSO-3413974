# Casos de uso del sistema y explicación de sus relaciones

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama:**
  - Archivo editable Draw.io: [`03-diagrama-casos-uso.drawio`](./03-diagrama-casos-uso.drawio)
  - Imagen PNG: [`03-diagrama-casos-uso.png`](./03-diagrama-casos-uso.png)
  - Imagen SVG: [`03-diagrama-casos-uso.svg`](./03-diagrama-casos-uso.svg)

---

## 1. Frontera del sistema y actores (quiénes usan el programa)

- **Frontera del sistema:** Es el recuadro grande llamado `Sistema de Gestión y Toma de Asistencia SENA`. Todo lo que está adentro son funciones del programa y los actores van afuera.

| Actor | Tipo | Qué hace en el sistema |
| :--- | :---: | :--- |
| **Usuario Institucional** | Actor general (padre) | Representa a cualquier persona registrada en el SENA (instructor, aprendiz o coordinador) que entra al sistema con su documento y contraseña (`CU-01`). |
| **Instructor** | Actor primario (hereda de *Usuario Institucional*) | Crea la sesión de clase, muestra el código QR en el televisor o proyector del salón, revisa quiénes van llegando, marca o corrige asistencias manuales y mira reportes. |
| **Aprendiz** | Actor primario (hereda de *Usuario Institucional*) | Escanea el código QR desde su celular para registrar su asistencia, recibe su comprobante y puede consultar su propio historial. |
| **Coordinador Académico** | Actor primario (hereda de *Instructor*) | Puede consultar los reportes y alertas de inasistencia igual que el instructor, y además administra las fichas, competencias y usuarios del centro (`CU-11`). |
| **Temporizador del Sistema** | Actor secundario / reloj automático | Es el reloj interno que cada 20 segundos cambia el código QR automáticamente y cierra la sesión cuando se acaba el tiempo configurado. |

---

## 2. Lista de casos de uso del diagrama (11 casos con Verbo + Objeto)

> **Nota sobre cómo agrupamos el CRUD:** En vez de poner 4 casos separados para *"Crear usuario"*, *"Consultar usuario"*, *"Editar usuario"* y *"Desactivar usuario"*, los unimos en un solo caso llamado **`CU-11 · Administrar catálogo de usuarios y fichas`**, tal como pide la rúbrica.

| Código | Nombre del caso de uso (Verbo + Objeto) | Quién lo inicia | Para qué sirve |
| :---: | :--- | :--- | :--- |
| **CU-01** | **Autenticar usuario** | Usuario Institucional (Instructor, Aprendiz, Coordinador) | Validar el documento/correo y contraseña del usuario y revisar que su cuenta esté activa. |
| **CU-02** | **Gestionar sesiones de asistencia** | Instructor / Temporizador del Sistema | Crear una sesión de clase eligiendo ficha, competencia, ambiente y duración, o cerrarla cuando termina el tiempo. |
| **CU-03** | **Generar código QR dinámico** | Incluido en `CU-02` / Temporizador del Sistema | Crear el código QR de la clase y cambiarlo cada 20 segundos para que no puedan mandarlo por foto a personas fuera del salón. |
| **CU-04** | **Registrar asistencia por código QR** | Aprendiz | Escanear el QR con el celular, tener 2 minutos de plazo para escribir documento y clave, y confirmar la asistencia. |
| **CU-05** | **Validar pertenencia y unicidad de asistencia** | Incluido en `CU-04` | Revisar obligatoriamente que la clase siga abierta, que el aprendiz sí sea de esa ficha y que no haya registrado asistencia antes en esa misma clase. |
| **CU-06** | **Emitir comprobante digital de asistencia** | Incluido en `CU-04` | Entregarle al aprendiz en su pantalla un recibo con código único (`REC-3413974-XXXX`) y la hora exacta en que registró asistencia. |
| **CU-07** | **Registrar o corregir asistencia manualmente** | Instructor | Permitir que el instructor marque o cambie el estado de un aprendiz (`PRESENTE`, `TARDANZA`, `AUSENTE`, `EXCUSADO`) escribiendo una observación cuando el aprendiz no tiene celular o hubo falla de red. |
| **CU-08** | **Justificar inasistencia con soporte** | Extiende a `CU-07` (Instructor) | Guardar los datos de la excusa médica o permiso institucional cuando el instructor marca a un aprendiz como `EXCUSADO`. |
| **CU-09** | **Consultar historial y alertas de deserción** | Instructor / Coordinador / Aprendiz | Buscar asistencias anteriores filtrando por ficha, fecha o aprendiz, y ver en colores (verde, amarillo o rojo) quién tiene riesgo de deserción por faltas. |
| **CU-10** | **Exportar reporte consolidado de asistencia** | Extiende a `CU-09` (Instructor / Coordinador) | Descargar en un archivo de Excel (`.xls`) o `.csv` la tabla de asistencias que se está consultando en pantalla. |
| **CU-11** | **Administrar catálogo de usuarios y fichas** | Coordinador Académico / Instructor | Registrar o actualizar aprendices, instructores, fichas y competencias del centro, evitando documentos o correos repetidos. |

---

## 3. Explicación en una línea de cada relación (`«include»`, `«extend»` y herencia)

### 3.1 Relaciones `«include»` (Son pasos OBLIGATORIOS que siempre se hacen; la flecha va del caso principal al caso incluido)

| Caso principal (de donde sale la flecha) | Relación | Caso incluido (a donde llega la flecha) | Por qué es `«include»` (explicación en una línea) |
| :--- | :---: | :--- | :--- |
| `CU-02 · Gestionar sesiones de asistencia` | `«include»` ──► | `CU-03 · Generar código QR dinámico` | **Justificación:** Porque cada vez que el instructor abre una sesión de clase activa, el sistema siempre tiene que generar su código QR de inmediato. |
| `CU-04 · Registrar asistencia por código QR` | `«include»` ──► | `CU-05 · Validar pertenencia y unicidad de asistencia` | **Justificación:** Porque siempre que un aprendiz intenta registrar asistencia por QR, el sistema obligatoriamente debe revisar que sea de esa ficha y que no esté repetido. |
| `CU-04 · Registrar asistencia por código QR` | `«include»` ──► | `CU-06 · Emitir comprobante digital de asistencia` | **Justificación:** Porque todo registro de asistencia por QR que sale bien entrega siempre al final el comprobante digital al aprendiz. |

### 3.2 Relaciones `«extend»` (Son pasos OPCIONALES que solo pasan bajo una condición; la flecha va del caso opcional al caso principal)

| Caso opcional (de donde sale la flecha) | Relación | Caso principal (a donde llega la flecha) | Punto de extensión y condición | Por qué es `«extend»` (explicación en una línea) |
| :--- | :---: | :--- | :--- | :--- |
| `CU-08 · Justificar inasistencia con soporte` | `«extend»` ──► | `CU-07 · Registrar o corregir asistencia manualmente` | **Punto:** `SeleccionEstadoManual` · **Condición:** `[si el estado elegido es EXCUSADO]` | **Justificación:** Porque pedir los datos de una excusa médica es opcional y solo se hace cuando el instructor elige el estado `EXCUSADO`. |
| `CU-10 · Exportar reporte consolidado de asistencia` | `«extend»` ──► | `CU-09 · Consultar historial y alertas de deserción` | **Punto:** `ResultadosEnPantalla` · **Condición:** `[si el usuario oprime descargar Excel o CSV]` | **Justificación:** Porque uno puede entrar solo a mirar el historial en pantalla; descargar el archivo Excel/CSV es opcional. |

### 3.3 Herencia (Generalización) entre actores

| Actor hijo | Relación | Actor padre | Explicación en una línea |
| :--- | :---: | :--- | :--- |
| `Instructor` y `Aprendiz` | Herencia (`──▷`) | `Usuario Institucional` | **Justificación:** Ambos son usuarios del SENA que comparten la función de iniciar sesión (`CU-01`). |
| `Coordinador Académico` | Herencia (`──▷`) | `Instructor` | **Justificación:** El coordinador puede hacer las mismas consultas que el instructor y además tiene el permiso de administrar fichas y usuarios (`CU-11`). |
