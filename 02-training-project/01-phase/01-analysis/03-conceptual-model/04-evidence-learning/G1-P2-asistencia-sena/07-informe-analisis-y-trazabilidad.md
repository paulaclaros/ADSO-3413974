# Informe de análisis (Anexo E) y Matriz de trazabilidad (Anexo C)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA

---

## 1. Informe de análisis (Anexo E)

### 1.1 Resumen de los requisitos que analizamos
Nuestro proyecto **Sistema de Toma de Asistencia SENA** busca solucionar el tiempo que se pierde en clase llamando a lista en papel, evitar que un aprendiz firme por otro o mande foto del código QR a compañeros que no fueron a clase, y facilitar la consulta de quiénes están faltando mucho.

A partir de los trabajos que hicimos en las semanas 17 y 18 (`Sistema de Asistencia.docx` y `Gestor_Asistencia_SENA_21.docx`), organizamos las necesidades del sistema en **12 Requisitos Funcionales (`RF-01` al `RF-12`)** y **6 Requisitos No Funcionales (`RNF-01` al `RNF-06`)**:
- **Qué hace el sistema (Requisitos Funcionales):** Permite iniciar sesión según el rol (`RF-01`), que el instructor cree y cierre la sesión de clase por ficha, competencia y ambiente (`RF-02`, `RF-04`), que el sistema muestre un código QR que cambia cada 20 segundos (`RF-03`), que el aprendiz escanee el QR desde su celular teniendo 2 minutos de reserva para escribir su documento y clave (`RF-05`), validar que el aprendiz sí pertenezca a esa ficha y no se registre dos veces (`RF-06`), darle un comprobante digital `REC-*` (`RF-07`), permitir que el instructor marque o corrija asistencias manualmente con observación (`RF-08`) o registre una excusa médica (`RF-09`), consultar el historial con alertas por inasistencia (`RF-10`), descargar reportes en Excel `.xls` o `.csv` (`RF-11`) y administrar usuarios y fichas (`RF-12`).
- **Condiciones de calidad y seguridad (Requisitos No Funcionales):** Guardar las contraseñas protegidas con hash y sal (`RNF-01`), rotar el QR cada 20 segundos con reserva de 2 minutos (`RNF-02`), bloquear registros repetidos de un mismo aprendiz en la misma sesión (`RNF-03`), responder en menos de 1,5 segundos en el salón (`RNF-04`), que la pantalla se adapte bien a celular y computador (`RNF-05`) y no mostrar listas con los nombres de los compañeros en el celular por privacidad (`RNF-06`).

### 1.2 Enlaces a todos los modelos que entregamos
- **Caracterización y elección de metodología (Scrum + UML):** [`../G1-P1-asistencia-sena/01-caracterizacion-y-metodologia.md`](../G1-P1-asistencia-sena/01-caracterizacion-y-metodologia.md)
- **Plan de 8 actividades de análisis:** [`../G1-P1-asistencia-sena/02-plan-actividades-analisis.md`](../G1-P1-asistencia-sena/02-plan-actividades-analisis.md)
- **Diagrama de casos de uso (11 casos, 5 actores, 3 `include` y 2 `extend`):** [`../G1-P1-asistencia-sena/03-diagrama-casos-uso.drawio`](../G1-P1-asistencia-sena/03-diagrama-casos-uso.drawio) | [`Imagen PNG`](../G1-P1-asistencia-sena/03-diagrama-casos-uso.png) | [`Explicación`](../G1-P1-asistencia-sena/03-casos-de-uso-y-relaciones.md)
- **Diagramas de actividades (`CU-04` y `CU-07`):** [`01-diagramas-actividades.md`](./01-diagramas-actividades.md) | [`Actividades QR (.png)`](./01-diagrama-actividades-qr.png) | [`Actividades Manual (.png)`](./01-diagrama-actividades-manual.png)
- **Plantillas extendidas de 3 casos de uso (`CU-02`, `CU-04`, `CU-07`):** [`02-plantillas-casos-uso-extendidas.md`](./02-plantillas-casos-uso-extendidas.md)
- **Modelo de dominio (10 clases conceptuales del negocio):** [`03-modelo-dominio.md`](./03-modelo-dominio.md) | [`Editable (.drawio)`](./03-modelo-dominio.drawio) | [`Imagen PNG`](./03-modelo-dominio.png)
- **Modelo Entidad-Relación MER (8 entidades en Pata de Gallo):** [`04-modelo-entidad-relacion.md`](./04-modelo-entidad-relacion.md) | [`Editable (.drawio)`](./04-modelo-entidad-relacion.drawio) | [`Imagen PNG`](./04-modelo-entidad-relacion.png)
- **Prototipo inicial (4 pantallas rotuladas por caso de uso):** [`05-prototipo-inicial.md`](./05-prototipo-inicial.md) | [`Prototipo HTML`](./prototipo-asistencia.html)

### 1.3 Resultado de la verificación y mejoras aplicadas
Al revisar nuestros trabajos anteriores con la lista de chequeo de **16 criterios** ([`06-verificacion-y-ajustes.md`](./06-verificacion-y-ajustes.md)):
- **En la primera revisión:** Cumplían 8 de los 16 puntos, porque al diagrama de casos de uso le faltaban funciones y relaciones `include`/`extend`, el diagrama de clases tenía cosas de programación mezcladas, el MER de la semana 21 era de otro ejercicio y a las pantallas del prototipo les faltaba el título del caso de uso.
- **Después de los 6 ajustes realizados:** Corregimos todos esos puntos y en la segunda revisión cumplimos **16 de 16 criterios (100 %)**.

---

## 2. Anexo C. Matriz de trazabilidad completa (100 % de los Requisitos Funcionales)

Esta tabla muestra cómo cada uno de los 12 Requisitos Funcionales (`RF-01` al `RF-12`) está conectado con su caso de uso, su diagrama de actividades, su plantilla, su clase en el modelo de dominio, su entidad en el MER y su pantalla en el prototipo:

| Requisito | Caso de uso (`G1-P1`) | Diagrama de actividades | Plantilla extendida | Clase de dominio | Entidad del MER | Pantalla del prototipo |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| **RF-01** (Iniciar sesión por rol) | `CU-01 · Autenticar usuario` | Paso previo en `CU-04` y `CU-07` | Precondición 1 de `CU-02`, `CU-04` y `CU-07` | `UsuarioInstitucional`, `Instructor`, `Aprendiz`, `CoordinadorAcademico` | `USUARIO` | Login en [`prototipo-asistencia.html`](./prototipo-asistencia.html) y [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png) |
| **RF-02** (Crear sesión de clase por ficha y competencia) | `CU-02 · Gestionar sesiones de asistencia` | — *(Detallado en plantilla `CU-02`)* | Plantilla 1: `CU-02` (Pasos 1 al 6) | `SesionAsistencia`, `FichaCaracterizacion`, `Competencia`, `AmbienteFormacion`, `Instructor` | `SESION_ASISTENCIA`, `FICHA`, `COMPETENCIA`, `FICHA_COMPETENCIA`, `AMBIENTE` | **Pantalla 1:** [`mockup-cu02-crear-sesion.png`](./mockup-cu02-crear-sesion.png) |
| **RF-03** (Generar código QR que cambia cada 20 s) | `CU-03 · Generar código QR dinámico` (incluido en `CU-02`) | Diagrama 1 (`CU-04`, revisión del QR) | Plantilla 1: `CU-02` (Paso 5 y flujo alterno `5a`) | `SesionAsistencia` | `SESION_ASISTENCIA` | **Pantalla 1:** [`mockup-cu02-crear-sesion.png`](./mockup-cu02-crear-sesion.png) |
| **RF-04** (Cerrar sesión y marcar ausentes) | `CU-02 · Gestionar sesiones de asistencia` | — *(Detallado en plantilla `CU-02`)* | Plantilla 1: `CU-02` (Pasos 7 y 8, flujo alterno `7a`) | `SesionAsistencia`, `RegistroAsistencia` | `SESION_ASISTENCIA`, `ASISTENCIA` | **Pantalla 1:** [`mockup-cu02-crear-sesion.png`](./mockup-cu02-crear-sesion.png) |
| **RF-05** (Escanear QR con 2 min de reserva en celular) | `CU-04 · Registrar asistencia por código QR` | **Diagrama 1:** [`01-diagrama-actividades-qr.png`](./01-diagrama-actividades-qr.png) | Plantilla 2: `CU-04` (Pasos 1 al 4, flujo `1a`, excepciones `2b`, `4b`) | `SesionAsistencia`, `Aprendiz`, `RegistroAsistencia` | `SESION_ASISTENCIA`, `USUARIO`, `ASISTENCIA` | **Pantalla 2:** [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png) |
| **RF-06** (Validar que sea de la ficha y no repita asistencia) | `CU-05 · Validar pertenencia y unicidad de asistencia` (incluido en `CU-04`) | **Diagrama 1:** [`01-diagrama-actividades-qr.png`](./01-diagrama-actividades-qr.png) | Plantilla 2: `CU-04` (Paso 5 y excepciones `5b`, `6b`) | `FichaCaracterizacion`, `Aprendiz`, `SesionAsistencia`, `RegistroAsistencia` | `FICHA`, `USUARIO`, `SESION_ASISTENCIA`, `ASISTENCIA` | **Pantalla 2:** [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png) |
| **RF-07** (Entregar comprobante digital `REC-*`) | `CU-06 · Emitir comprobante digital de asistencia` (incluido en `CU-04`) | **Diagrama 1:** [`01-diagrama-actividades-qr.png`](./01-diagrama-actividades-qr.png) | Plantilla 2: `CU-04` (Pasos 7 y 8) | `RegistroAsistencia` | `ASISTENCIA` | **Pantalla 2:** [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png) |
| **RF-08** (Marcar o corregir asistencia manualmente) | `CU-07 · Registrar o corregir asistencia manualmente` | **Diagrama 2:** [`01-diagrama-actividades-manual.png`](./01-diagrama-actividades-manual.png) | Plantilla 3: `CU-07` (Pasos 1 al 8, flujo `4a`, excepciones `2b`, `6b`) | `Instructor`, `Aprendiz`, `SesionAsistencia`, `RegistroAsistencia` | `USUARIO`, `SESION_ASISTENCIA`, `ASISTENCIA` | **Pantalla 3:** [`mockup-cu07-lista-manual.png`](./mockup-cu07-lista-manual.png) |
| **RF-09** (Registrar soporte de excusa médica o permiso) | `CU-08 · Justificar inasistencia con soporte` (extiende a `CU-07`) | **Diagrama 2:** [`01-diagrama-actividades-manual.png`](./01-diagrama-actividades-manual.png) | Plantilla 3: `CU-07` (Flujo alterno `5a` y excepción `6b`) | `RegistroAsistencia`, `ExcusaInasistencia` | `ASISTENCIA`, `EXCUSA_SOPORTE` | **Pantalla 3:** [`mockup-cu07-lista-manual.png`](./mockup-cu07-lista-manual.png) |
| **RF-10** (Consultar historial con filtros y alertas de faltas) | `CU-09 · Consultar historial y alertas de deserción` | — *(Consulta de historial)* | — *(Alimentado por `CU-02`, `CU-04`, `CU-07`)* | `Aprendiz`, `FichaCaracterizacion`, `RegistroAsistencia` | `USUARIO`, `FICHA`, `SESION_ASISTENCIA`, `ASISTENCIA` | **Pantalla 4:** [`mockup-cu09-historial-reportes.png`](./mockup-cu09-historial-reportes.png) |
| **RF-11** (Descargar reporte en Excel `.xls` o `.csv`) | `CU-10 · Exportar reporte consolidado de asistencia` (extiende a `CU-09`) | — *(Extensión de descarga)* | — *(Extiende a `CU-09`)* | `FichaCaracterizacion`, `SesionAsistencia`, `RegistroAsistencia` | `FICHA`, `SESION_ASISTENCIA`, `ASISTENCIA`, `USUARIO` | **Pantalla 4:** [`mockup-cu09-historial-reportes.png`](./mockup-cu09-historial-reportes.png) |
| **RF-12** (Administrar usuarios, fichas y competencias) | `CU-11 · Administrar catálogo de usuarios y fichas` | — *(Gestión de datos base)* | Precondición 2 de `CU-02` | `CoordinadorAcademico`, `UsuarioInstitucional`, `FichaCaracterizacion`, `Competencia` | `USUARIO`, `FICHA`, `COMPETENCIA`, `FICHA_COMPETENCIA` | Módulo de usuarios en [`prototipo-asistencia.html`](./prototipo-asistencia.html) |
