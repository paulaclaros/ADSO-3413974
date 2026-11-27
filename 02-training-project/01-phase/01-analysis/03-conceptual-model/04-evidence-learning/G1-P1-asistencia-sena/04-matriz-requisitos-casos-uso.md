# Lista de requisitos del proyecto y matriz Requisito → Caso de Uso

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA

---

## 1. Diferencia entre Requisitos Funcionales (RF) y No Funcionales (RNF)

A partir del documento de requisitos que hicimos en la semana 17 (`Sistema de Asistencia.docx`) y la tabla MoSCoW de la semana 18 (`Gestor_Asistencia_SENA_21.docx`), organizamos los requisitos en dos grupos claros:
- **Requisitos Funcionales (`RF`):** Son las funciones o acciones que el usuario puede hacer dentro del sistema (por ejemplo: iniciar sesión, abrir una clase, escanear el código QR, corregir una asistencia o descargar un reporte). **Estos sí se convierten en casos de uso.**
- **Requisitos No Funcionales (`RNF`):** Son las condiciones de seguridad, rapidez y diseño que debe cumplir el sistema (por ejemplo: que responda rápido, que se vea bien en celular o que las contraseñas estén protegidas). **Estos no son casos de uso**, sino reglas de calidad que aplican sobre el sistema.

---

## 2. Matriz de Requisitos Funcionales → Casos de Uso (100 % cubiertos)

| Código | Qué pide el Requisito Funcional | Prioridad MoSCoW | Caso de uso que lo cumple | Quién lo usa | ¿Está cubierto? |
| :---: | :--- | :---: | :--- | :--- | :---: |
| **RF-01** | Permitir que instructores, aprendices y coordinadores inicien sesión con su documento o correo institucional y contraseña, revisando que el usuario esté activo. | Must Have | `CU-01 · Autenticar usuario` | Usuario Institucional (Instructor, Aprendiz, Coordinador) | Sí (100 %) |
| **RF-02** | Permitir que el instructor cree una sesión de asistencia eligiendo la ficha, la competencia, el salón (ambiente), el tema de clase y cuántos minutos estará abierta. | Must Have | `CU-02 · Gestionar sesiones de asistencia` | Instructor | Sí (100 %) |
| **RF-03** | Generar un código QR único para la sesión activa que cambie automáticamente cada 20 segundos (o cuando el instructor oprima el botón de rotar) para evitar que le manden foto a compañeros que no están en el salón. | Must Have | `CU-03 · Generar código QR dinámico` (incluido en `CU-02`) | Instructor, Temporizador del Sistema | Sí (100 %) |
| **RF-04** | Cerrar la sesión de asistencia cuando el instructor lo indique o cuando se acabe el tiempo, marcando automáticamente como `AUSENTE` a los aprendices de la ficha que no registraron asistencia. | Must Have | `CU-02 · Gestionar sesiones de asistencia` | Instructor, Temporizador del Sistema | Sí (100 %) |
| **RF-05** | Permitir que el aprendiz escanee el código QR con su celular y darle una reserva de 2 minutos en pantalla para que alcance a escribir su documento y contraseña sin que se le venza el código mientras escribe. | Must Have | `CU-04 · Registrar asistencia por código QR` | Aprendiz | Sí (100 %) |
| **RF-06** | Revisar antes de guardar la asistencia por QR que la sesión siga abierta, que el aprendiz sí pertenezca a esa ficha y que no haya registrado asistencia dos veces en la misma sesión. | Must Have | `CU-05 · Validar pertenencia y unicidad de asistencia` (incluido en `CU-04`) | Aprendiz (validación obligatoria del sistema) | Sí (100 %) |
| **RF-07** | Mostrarle al aprendiz en su celular un comprobante digital con número único (`REC-3413974-XXXX`), fecha, hora exacta y estado registrado. | Should Have | `CU-06 · Emitir comprobante digital de asistencia` (incluido en `CU-04`) | Aprendiz | Sí (100 %) |
| **RF-08** | Permitir que el instructor marque o corrija manualmente la asistencia de un aprendiz (`PRESENTE`, `TARDANZA`, `AUSENTE` o `EXCUSADO`) guardando quién hizo el cambio, la observación y que fue con método `MANUAL`. | Must Have | `CU-07 · Registrar o corregir asistencia manualmente` | Instructor | Sí (100 %) |
| **RF-09** | Permitir anotar el motivo y el número o referencia del soporte médico o permiso cuando a un aprendiz se le marque el estado `EXCUSADO`. | Should Have | `CU-08 · Justificar inasistencia con soporte` (extiende a `CU-07`) | Instructor | Sí (100 %) |
| **RF-10** | Permitir consultar el historial de asistencias filtrando por ficha, aprendiz, estado, fecha o método (`QR`/`MANUAL`), mostrando un semáforo de alerta (`BAJO`, `MEDIO`, `ALTO`) según las fallas acumuladas. | Should Have | `CU-09 · Consultar historial y alertas de deserción` | Instructor, Coordinador, Aprendiz | Sí (100 %) |
| **RF-11** | Permitir descargar en formato Excel (`.xls`) o `.csv` la tabla de asistencias filtrada en el historial. | Should Have | `CU-10 · Exportar reporte consolidado de asistencia` (extiende a `CU-09`) | Instructor, Coordinador | Sí (100 %) |
| **RF-12** | Permitir registrar, editar y activar o desactivar aprendices, instructores, fichas y competencias, evitando que se guarden documentos o correos repetidos. | Must Have | `CU-11 · Administrar catálogo de usuarios y fichas` | Coordinador Académico, Instructor | Sí (100 %) |

- **Total de requisitos funcionales:** 12 (`RF-01` al `RF-12`).
- **Requisitos cubiertos por casos de uso:** **12 de 12 (100 %)**, cumpliendo de sobra el mínimo del 90 % que pide la guía. *(Lo que habíamos dejado en MoSCoW como Won't Have, como huella dactilar o reconocimiento facial, no entra en esta versión).*

---

## 3. Requisitos No Funcionales (RNF) del proyecto

| Código | Tipo | Qué exige el Requisito No Funcional | En qué casos de uso influye | Por qué es No Funcional |
| :---: | :--- | :--- | :--- | :--- |
| **RNF-01** | **Seguridad de contraseñas** | Las contraseñas no se pueden guardar en texto normal; deben guardarse protegidas con hash y sal (`scrypt`). | `CU-01`, `CU-11` | Es una regla de seguridad interna sobre cómo se guarda la clave, no una acción nueva del usuario. |
| **RNF-02** | **Seguridad del código QR** | El código QR proyectado debe cambiar cada 20 segundos invalidando el anterior, y la reserva en el celular dura máximo 2 minutos (120 segundos). | `CU-03`, `CU-04`, `CU-05` | Es una condición de tiempo para evitar trampas con fotos del QR. |
| **RNF-03** | **Sin registros duplicados** | La base de datos debe impedir que se guarden dos asistencias del mismo aprendiz en la misma sesión de clase. | `CU-04`, `CU-05`, `CU-07` | Es una regla de control de datos para que nunca queden filas repetidas. |
| **RNF-04** | **Rapidez (Rendimiento)** | Cuando los aprendices escanean el QR en el salón, la confirmación debe tardar menos de 1,5 segundos soportando hasta 40 aprendices de una ficha al mismo tiempo. | `CU-04`, `CU-05`, `CU-06` | Mide qué tan rápido responde el sistema. |
| **RNF-05** | **Diseño adaptable a celular** | Las pantallas deben acomodarse bien tanto en celulares pequeños (`375 px` de ancho) como en el computador o televisor del salón (`1920 px`). | Todos (`CU-01` al `CU-11`) | Es una característica visual de cómo se acomoda la pantalla. |
| **RNF-06** | **Privacidad de datos** | En el celular del aprendiz no debe aparecer ninguna lista desplegable con los nombres ni documentos de sus compañeros (por protección de datos personales, Ley 1581 de 2012). | `CU-04` | Es una regla de privacidad en el formulario móvil. |
