# Prototipo inicial del sistema (Pantallas rotuladas por caso de uso)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Archivo HTML navegable en esta carpeta:** [`prototipo-asistencia.html`](./prototipo-asistencia.html) (mejorado a partir del archivo `code.html` de la semana 17)

---

## 1. Pantallas entregadas y qué caso de uso atiende cada una

La guía pide mínimo 3 pantallas rotuladas con su caso de uso. Aquí entregamos **4 pantallas**, cada una con su título arriba indicando qué caso de uso cumple:

| Pantalla | Caso de uso que atiende (Rótulo) | Qué muestra la pantalla | Archivo de imagen |
| :---: | :--- | :--- | :--- |
| **Pantalla 1** | **`CU-02 · Gestionar sesiones de asistencia`** *(incluye `CU-03 · Generar código QR dinámico`)* | Formulario donde el instructor abre la clase para la ficha 3413974 y pantalla que proyecta el código QR cambiando cada 20 segundos. | [`mockup-cu02-crear-sesion.png`](./mockup-cu02-crear-sesion.png) |
| **Pantalla 2** | **`CU-04 · Registrar asistencia por código QR`** *(incluye `CU-05` y `CU-06`)* | Pantalla del celular del aprendiz con el reloj de 2 minutos de reserva para escribir su documento y clave, y el comprobante `REC-3413974-0015`. | [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png) |
| **Pantalla 3** | **`CU-07 · Registrar o corregir asistencia manualmente`** *(extiende a `CU-08`)* | Lista de aprendices en vivo donde el instructor puede cambiar el estado manualmente (`PRESENTE`, `TARDANZA`, `AUSENTE`, `EXCUSADO`) escribiendo la observación. | [`mockup-cu07-lista-manual.png`](./mockup-cu07-lista-manual.png) |
| **Pantalla 4** | **`CU-09 · Consultar historial y alertas de deserción`** *(extiende a `CU-10`)* | Tabla de historial con filtros por ficha y estado, semáforo de riesgo por faltas y botones para descargar el reporte en Excel (`.xls`) o `.csv`. | [`mockup-cu09-historial-reportes.png`](./mockup-cu09-historial-reportes.png) |

---

## 2. Imágenes de las 4 pantallas rotuladas

### Pantalla 1 — `CU-02 · Gestionar sesiones de asistencia` (y `CU-03 · Generar código QR dinámico`)
Muestra cómo el instructor elige la ficha, la competencia y el ambiente, y cómo se proyecta el código QR con su contador de 20 segundos y los botones para rotar el código o cerrar la clase.

![Pantalla 1 - CU-02](./mockup-cu02-crear-sesion.png)

---

### Pantalla 2 — `CU-04 · Registrar asistencia por código QR` (con `CU-05` y `CU-06`)
Muestra la vista en el celular cuando el aprendiz escanea el QR: le da 2 minutos (`02:00`) para escribir su documento y clave (sin mostrar nombres de otros compañeros por privacidad) y al final le entrega su comprobante `REC-3413974-0015`.

![Pantalla 2 - CU-04](./mockup-cu04-escaneo-qr.png)

---

### Pantalla 3 — `CU-07 · Registrar o corregir asistencia manualmente` (y `CU-08 · Justificar inasistencia`)
Muestra la lista del curso en tiempo real y las opciones para que el instructor marque o corrija la asistencia manualmente dejando una observación obligatoria (o los datos de la excusa si elige `EXCUSADO`).

![Pantalla 3 - CU-07](./mockup-cu07-lista-manual.png)

---

### Pantalla 4 — `CU-09 · Consultar historial y alertas de deserción` (y `CU-10 · Exportar reporte`)
Muestra los filtros para buscar asistencias pasadas y los botones para exportar la tabla a Excel (`.xls`) o `.csv`.

![Pantalla 4 - CU-09](./mockup-cu09-historial-reportes.png)
