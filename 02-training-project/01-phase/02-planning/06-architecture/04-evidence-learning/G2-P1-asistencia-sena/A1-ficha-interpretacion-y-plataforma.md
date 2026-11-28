# A1. Ficha de interpretación del análisis y plataforma tecnológica

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Insumo de análisis en mi fork:** [`../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md`](../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md)

---

## 1. Requisitos Funcionales identificados del análisis (12 RF)

| ID | Requisito Funcional (del SRS / Informe de Análisis) | Actor principal | Prioridad |
| :---: | :--- | :--- | :---: |
| **RF-01** | Permitir el inicio de sesión de instructores, aprendices y coordinadores con documento o correo institucional y contraseña, validando que la cuenta esté activa. | Usuario Institucional | Must Have |
| **RF-02** | Permitir al instructor abrir una sesión de asistencia eligiendo ficha, competencia, ambiente, tema de clase y minutos de vigencia. | Instructor | Must Have |
| **RF-03** | Generar un código QR único para la sesión activa que rote automáticamente su token cada 20 segundos (o manualmente por el instructor) para evitar que se comparta por foto fuera del salón. | Instructor / Temporizador | Must Have |
| **RF-04** | Cerrar la sesión de asistencia manual o automáticamente al terminar su tiempo y marcar como `AUSENTE` a los aprendices activos de la ficha sin registro. | Instructor / Temporizador | Must Have |
| **RF-05** | Permitir al aprendiz escanear el QR desde su celular otorgando una reserva de 2 minutos (`scan_ticket`) para escribir su documento y clave. | Aprendiz | Must Have |
| **RF-06** | Validar antes de guardar la asistencia por QR que la sesión siga activa, que el aprendiz pertenezca a la ficha convocada y que no tenga un registro previo en la misma sesión. | Aprendiz (Sistema) | Must Have |
| **RF-07** | Emitir un comprobante digital único de asistencia (`REC-3413974-XXXX`) con fecha, hora exacta y estado asignado. | Aprendiz | Should Have |
| **RF-08** | Permitir al instructor registrar o corregir manualmente el estado de asistencia (`PRESENTE`, `TARDANZA`, `AUSENTE`, `EXCUSADO`) guardando el método `MANUAL`, observación y autor. | Instructor | Must Have |
| **RF-09** | Permitir registrar el tipo de excusa, entidad emisora y referencia del soporte médico o institucional cuando se asigne el estado `EXCUSADO`. | Instructor | Should Have |
| **RF-10** | Consultar el historial de asistencias filtrando por ficha, aprendiz, fecha, estado y método, calculando el nivel de riesgo de deserción (`BAJO`, `MEDIO`, `ALTO`). | Instructor / Coordinador / Aprendiz | Should Have |
| **RF-11** | Exportar los resultados filtrados del historial a archivos descargables en formato Excel (`.xls`) y `.csv`. | Instructor / Coordinador | Should Have |
| **RF-12** | Administrar el catálogo de usuarios, fichas, competencias y ambientes, impidiendo documentos o correos repetidos. | Coordinador / Instructor | Must Have |

---

## 2. Requisitos No Funcionales y restricciones del caso (6 RNF)

| ID | Categoría | Descripción medible del Requisito No Funcional |
| :---: | :--- | :--- |
| **RNF-01** | **Seguridad de credenciales** | Las contraseñas deben guardarse con algoritmo de hash y sal criptográfica (`scrypt`, sal de 16+ bytes) y nunca en texto plano. |
| **RNF-02** | **Seguridad antifraude QR** | El código QR proyectado debe rotar cada 20 segundos invalidando códigos previos, manteniendo una reserva de 120 segundos para quien ya escaneó. |
| **RNF-03** | **Integridad relacional** | La base de datos debe impedir registros duplicados por sesión y aprendiz mediante llave única compuesta `UNIQUE(id_sesion, id_aprendiz)` y llaves foráneas activas. |
| **RNF-04** | **Desempeño en aula** | La validación y registro de asistencia por QR debe responder en menos de 1,5 segundos con hasta 40 aprendices de una ficha conectándose al tiempo en el salón. |
| **RNF-05** | **Usabilidad y diseño móvil** | La interfaz web debe adaptarse sin desborde horizontal desde pantallas de celular (`375 px`) hasta pantallas o proyectores de salón (`1920 px`). |
| **RNF-06** | **Privacidad (Ley 1581/2012)** | La vista móvil de escaneo no debe mostrar listas desplegables con nombres ni documentos de otros compañeros de la ficha. |

**Actores y restricciones operativas:**
- **Actores:** `Instructor`, `Aprendiz`, `Coordinador Académico` y `Temporizador del Sistema`.
- **Restricciones del entorno SENA:** En los ambientes de formación algunos aprendices pueden no tener datos móviles o celular disponible, por lo que el sistema debe funcionar en la red local del ambiente y ofrecer siempre la contingencia de registro manual por parte del instructor.

---

## 3. Selección y justificación de la plataforma tecnológica

| Componente de plataforma | Elección para el proyecto | Justificación con 3 condiciones concretas de nuestro caso |
| :--- | :--- | :--- |
| **Lenguaje orientado a objetos (Backend y Frontend)** | **JavaScript (ES6+ con programación orientada a objetos en Node.js)** | **1. Concurrencia en el salón (`RNF-04`):** El modelo orientado a eventos de Node.js atiende sin bloqueo a los 30-40 aprendices de una ficha cuando escanean el QR al mismo tiempo en menos de 1,5 s.<br>**2. Soporte nativo de criptografía (`RNF-01`, `RNF-02`):** Incluye el módulo nativo `node:crypto` para generar hashes `scrypt` con sal y tokens aleatorios para rotar el QR cada 20 segundos sin librerías externas inseguras.<br>**3. Mismo lenguaje en servidor y navegador (`RNF-05`):** Permite programar las clases de dominio, servicios y validaciones en el mismo lenguaje que usa la interfaz web responsiva del instructor y del aprendiz. |
| **Tipo y motor de base de datos** | **Base de Datos Relacional SQL (SQLite / PostgreSQL compatible con SQL estándar)** | **1. Regla estricta de no duplicidad (`RF-06`, `RNF-03`):** El modelo relacional garantiza mediante transacciones ACID y la restricción `UNIQUE(id_sesion, id_aprendiz)` que ningún aprendiz pueda registrar dos asistencias en la misma sesión aunque mande dos peticiones seguidas.<br>**2. Relaciones estructuradas del negocio SENA (`RF-02`, `RF-10`):** Las fichas, competencias, sesiones, aprendices, asistencias y excusas tienen relaciones claras `1:N` y `N:M` que requieren integridad referencial (`FOREIGN KEY` con `ON DELETE`) y consultas SQL con `JOIN` y `GROUP BY` para los reportes.<br>**3. Portabilidad en ambientes de formación:** Funciona de inmediato en los equipos del ambiente sin requerir servidores externos pagos y mantiene compatibilidad total con motores SQL empresariales. |

---

## 4. Lista de entregables de diseño definidos para esta guía

1. **A1 (`A1-ficha-interpretacion-y-plataforma.md`):** Ficha de interpretación de requisitos y justificación de plataforma.
2. **A2 (`A2-diagrama-clases.drawio`, `.png` y `.md`):** Diagrama de clases UML con 11 clases/interfaces, tipos, visibilidad, métodos, composición y polimorfismo.
3. **A3 (`A3-patrones-diseno.md`):** Aplicación justificada de 2 patrones GoF (*Strategy* y *Factory Method*) sobre el diagrama de clases.
4. **A4 (`A4-arquitectura-y-decisiones-rnf.md`, `.drawio` y `.png`):** Arquitectura en capas del sistema y tabla de decisiones frente a los RNF.
5. **A5 (`A5-vista-componentes.md`, `.drawio` y `.png`):** Vista de 6 componentes con interfaces provistas y requeridas.
6. **A6 (`A6-vista-despliegue.md`, `.drawio` y `.png`):** Vista de despliegue con 4 nodos, artefactos y protocolos de red.
7. **A7 (`A7-matriz-trazabilidad-diseno.md`):** Matriz de trazabilidad Análisis → Diseño al 100 %.
