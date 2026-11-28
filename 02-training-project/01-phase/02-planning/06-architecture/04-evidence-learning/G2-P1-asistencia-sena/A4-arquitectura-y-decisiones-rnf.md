# A4. Arquitectura del software y decisiones frente a los Requisitos No Funcionales

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Fuente editable Draw.io: [`A4-diagrama-arquitectura.drawio`](./A4-diagrama-arquitectura.drawio)
  - Imagen PNG: [`A4-diagrama-arquitectura.png`](./A4-diagrama-arquitectura.png)

---

## 1. Estilo arquitectónico seleccionado: **Arquitectura en Capas (Layered Architecture) con API RESTful**

El sistema se estructura en **4 capas estrictas** donde cada capa solo se comunica con la capa inmediatamente inferior (**sin saltos de capa**: la interfaz web nunca accede directo a la base de datos ni las rutas HTTP ejecutan SQL fuera de la capa de acceso a datos):

1. **Capa de Presentación (Cliente Web Responsivo MD3):** Vistas del Instructor (Dashboard, Proyección QR, Lista en Vivo, Reportes) y Portal Móvil del Aprendiz (Escaneo QR con reloj de 2 min y Comprobante Digital).
2. **Capa de Controladores / API REST (`HTTP/JSON`):** Enrutador y controladores que reciben las peticiones REST (`/api/auth`, `/api/sessions`, `/api/attendances`, `/api/reports`), validan cabeceras `Bearer Token` y entregan respuestas JSON con códigos HTTP estándar (`200`, `201`, `401`, `403`, `409`).
3. **Capa de Lógica de Negocio y Dominio:** Servicios y clases de dominio (`SesionAsistencia`, `GeneradorTokenQR`, estrategias `EstrategiaRegistroQR` y `EstrategiaRegistroManual`, `ExportadorReporteAsistencia`) donde residen las reglas de negocio del SENA.
4. **Capa de Acceso a Datos y Persistencia (Repositorio SQL):** Consultas parametrizadas preparadas (`Prepared Statements`) y transacciones sobre el motor relacional SQL (`fichas`, `competencias`, `usuarios`, `sesiones_asistencia`, `asistencias`, `excusas_soporte`).

### Estilo de comunicación entre componentes:
- Entre la **Capa de Presentación** y la **Capa de Controladores API**: Comunicación cliente-servidor mediante peticiones **HTTP/HTTPS REST síncronas** con carga útil en formato **JSON** (y descarga directa con `Content-Type: application/vnd.ms-excel` o `text/csv` para reportes), autenticadas mediante token de sesión en cabecera `Authorization: Bearer <token>`.
- Entre las **capas internas del servidor (Controladores → Negocio → Acceso a Datos)**: Invocación local de métodos sobre interfaces y objetos de dominio dentro del mismo proceso de Node.js, evitando latencia de red interna.

---

## 2. Alternativa arquitectónica descartada y razón técnica

- **Alternativa evaluada y descartada:** **Arquitectura de Microservicios distribuidos** (separar Autenticación, Generación de QR, Registro de Asistencia y Reportes en 4 contenedores independientes comunicados por colas de mensajes RabbitMQ/Kafka y bases de datos separadas).
- **Por qué se descartó en nuestro caso:**
  1. **Tamaño del equipo y complejidad operativa:** Para un equipo formativo de 4 aprendices y el volumen de un centro de formación SENA (~40 aprendices concurrentes por sesión de aula), desplegar y mantener múltiples microservicios introduce sobrecarga de red, latencia entre servicios y dificultad para mantener la restricción transaccional `UNIQUE(id_sesion, id_aprendiz)` en tiempo real.
  2. **Despliegue en aula local (`RNF-04`):** Una arquitectura monolítica modular en capas corre en un solo servidor liviano en la red del salón con latencias menores a `15 ms` y transacciones ACID inmediatas sobre una única base de datos relacional.

---

## 3. Tabla de decisiones arquitectónicas frente a los Requisitos No Funcionales (6 RNF)

| ID RNF | Requisito No Funcional | Decisión arquitectónica que lo atiende | Capa / Componente donde se aplica |
| :---: | :--- | :--- | :--- |
| **RNF-01** | **Seguridad de contraseñas** (almacenamiento seguro sin texto plano) | Incorporar en el módulo de seguridad de la Capa de Negocio el algoritmo de derivación **`scrypt` con sal criptográfica** y comparación en tiempo constante (`timingSafeEqual`) antes de pasar el hash a la Capa de Datos. | Capa de Negocio (`CompAutenticacionSeguridad`) y Capa de Datos (`tabla usuarios`). |
| **RNF-02** | **Seguridad antifraude del código QR** (rotación cada 20 s y reserva de 2 min) | Desacoplar en `GeneradorTokenQR` dos mecanismos temporales: un **token QR de proyección** que rota cada 20 s invalidando fotos antiguas y un **ticket de reserva (`scan_ticket`) en memoria con TTL de 120 s** que se entrega al celular apenas escanea un QR válido. | Capa de Negocio (`CompGestionSesionesQR` / `GeneradorTokenQR`). |
| **RNF-03** | **Integridad y bloqueo de doble asistencia** | Implementar **doble barrera de integridad**: validación previa en `EstrategiaRegistroQR` (Capa de Negocio, devolviendo `HTTP 409 Conflict`) respaldada por una restricción física `UNIQUE(id_sesion, id_aprendiz)` y llaves foráneas `ON DELETE CASCADE` en el motor SQL (Capa de Datos). | Capa de Negocio (`CompMotorAsistencia`) y Capa de Datos (`tabla asistencias`). |
| **RNF-04** | **Desempeño (< 1,5 s con 40 aprendices en aula)** | Usar **sentencias SQL precompiladas (`Prepared Statements`)** e índices sobre `(id_sesion, id_aprendiz)` y `token_qr_actual`, manteniendo los tickets de escaneo activos en una estructura `Map` en memoria RAM para validación en `< 10 ms`. | Capa de Controladores API y Capa de Acceso a Datos. |
| **RNF-05** | **Usabilidad y diseño responsivo (`375 px` a `1920 px`)** | Separar en la Capa de Presentación dos layouts adaptativos con CSS Grid/Flexbox (Material Design 3): vista de escritorio con menú lateral y QR de alto contraste para el proyector del instructor, y tarjetas móviles apiladas para el celular del aprendiz. | Capa de Presentación (`Cliente Web / Móvil`). |
| **RNF-06** | **Privacidad de datos personales (Ley 1581/2012)** | Diseñar el endpoint público `/api/public/qr-session` para que devuelva **únicamente metadatos no sensibles de la clase** (ficha, competencia, ambiente y tiempo restante), prohibiendo enviar la lista de aprendices a clientes no autenticados. | Capa de Controladores API y Capa de Presentación Móvil. |

---

## 4. Diagrama de Arquitectura en Capas

![Diagrama de Arquitectura](./A4-diagrama-arquitectura.png)
