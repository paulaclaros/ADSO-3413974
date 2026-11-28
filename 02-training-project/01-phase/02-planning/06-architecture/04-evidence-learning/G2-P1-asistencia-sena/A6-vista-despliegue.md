# A6. Vista de despliegue del software

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Archivos del diagrama en esta carpeta:**
  - Fuente editable Draw.io: [`A6-vista-despliegue.drawio`](./A6-vista-despliegue.drawio)
  - Imagen PNG: [`A6-vista-despliegue.png`](./A6-vista-despliegue.png)

---

## 1. Especificación de Nodos, Artefactos Alojados y Protocolos de Comunicación (4 Nodos)

La vista de despliegue modela los **4 nodos de ejecución** donde opera el sistema durante una jornada de formación en el SENA:

| # | Nodo de Despliegue | Entorno / Dispositivo | Artefactos de Software Alojados | Protocolo y Puerto de Comunicación |
| :---: | :--- | :--- | :--- | :--- |
| **Nodo 1** | **`«device» Dispositivo Móvil del Aprendiz`** | Smartphone Android / iOS (Navegador Móvil Chrome / Safari) | `portal-movil-qr.html`<br>`app-scanner-client.js`<br>`styles-md3.css` | Se conecta al **Nodo 3** mediante **`HTTPS / TLS 1.3 (TCP Puerto 443)`** (o `HTTP TCP 3000` en red local aislada de laboratorio Wi-Fi LAN). |
| **Nodo 2** | **`«device» Estación de Trabajo / Proyector del Instructor`** | PC del Ambiente de Formación SENA (Navegador Web Desktop) | `dashboard-instructor.html`<br>`qr-projector-live.js`<br>`reportes-export.js` | Se conecta al **Nodo 3** mediante **`HTTPS / TLS 1.3 (TCP Puerto 443)`** para gestionar sesiones, proyectar el QR cada 20 s y descargar reportes `.xls`/`.csv`. |
| **Nodo 3** | **`«executionEnvironment» Servidor de Aplicación Node.js`** | Servidor Linux / Windows del Centro de Formación (`Node.js v22 LTS`) | `server.js` (API REST)<br>`auth-scrypt.js`<br>`qr-rotator-service.js`<br>`attendance-engine.js`<br>`report-exporter.js` | Recibe tráfico `HTTPS (TCP 443 / 3000)` desde los Nodos 1 y 2, y se comunica con el **Nodo 4** mediante el canal de datos local / conector SQL. |
| **Nodo 4** | **`«databaseServer» Almacenamiento Relacional y Respaldos`** | Motor de Base de Datos Relacional (`SQLite 3 Engine` con archivo `asistencia.sqlite` en volumen protegido + carpeta de backups) | `asistencia.sqlite` (Esquema de 9 tablas normalizadas en 3FN)<br>`backup-diario.sh` (Copias `.bak` cifradas) | Comunicación transaccional desde el **Nodo 3** mediante **`Driver Nativo SQL / IPC Local (o TCP 5432 en despliegue PostgreSQL centralizado)`**. |

---

## 2. Decisiones de despliegue que responden directamente a Requisitos No Funcionales

1. **Decisión de Seguridad de Red (`RNF-01`, `RNF-06`):** Todo el tráfico entre los navegadores (celular del aprendiz y PC del instructor) y el servidor de aplicación viaja cifrado sobre **`HTTPS / TLS 1.3 (Puerto 443)`**, evitando que alguien conectado a la misma red Wi-Fi del salón pueda interceptar contraseñas o tokens de sesión en tránsito.
2. **Decisión de Desempeño y Baja Latencia en Aula (`RNF-04`):** Alojar el motor relacional SQLite (`asistencia.sqlite`) en almacenamiento SSD local acoplado directamente al servidor Node.js elimina saltos de red externos hacia internet durante el escaneo masivo de los 40 aprendices de la ficha, logrando tiempos de respuesta menores a `50 ms` (muy por debajo del límite de `1,5 segundos` exigido por `RNF-04`).
3. **Decisión de Disponibilidad y Contingencia (`RNF-03` y Políticas B6):** El Nodo 4 ejecuta un respaldo automático diario del archivo de base de datos relacional hacia un volumen separado de copias de seguridad, permitiendo restaurar el historial académico en menos de 15 minutos ante cualquier falla de disco.

---

## 3. Diagrama de la Vista de Despliegue UML

![Vista de Despliegue](./A6-vista-despliegue.png)
