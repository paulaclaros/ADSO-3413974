# Diagramas de actividades de los casos de uso principales

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Archivos de los diagramas en esta carpeta:**
  - Diagrama 1 (Registro por QR): [`01-diagrama-actividades-qr.drawio`](./01-diagrama-actividades-qr.drawio) y [`01-diagrama-actividades-qr.png`](./01-diagrama-actividades-qr.png)
  - Diagrama 2 (Registro manual): [`01-diagrama-actividades-manual.drawio`](./01-diagrama-actividades-manual.drawio) y [`01-diagrama-actividades-manual.png`](./01-diagrama-actividades-manual.png)

---

## 1. Diagrama de Actividades 1: `CU-04 · Registrar asistencia por código QR`

### Cómo está organizado este diagrama:
- **Calles (columnas por actor):** Tiene 3 calles: lo que hace el **Aprendiz** en su celular, lo que valida el **Sistema de Asistencia SENA** y lo que se actualiza en el panel del **Instructor**.
- **Decisiones con condiciones entre corchetes `[...]` (coinciden con la plantilla extendida de `CU-04`):**
  1. **¿Cómo lee el código?** → `[lectura por cámara móvil]` o `[1a: cámara averiada - digita código de sesión]`.
  2. **¿El código QR y la sesión están activos?** → `[código QR vigente]` sigue adelante; `[2b: código QR expirado o sesión cerrada]` muestra aviso y termina.
  3. **¿Confirmó antes de que se acabaran los 2 minutos de reserva?** → `[dentro de los 2 minutos]` sigue; `[4b: tiempo de reserva agotado]` pide volver a escanear.
  4. **¿El aprendiz sí es de esa ficha? (`CU-05`)** → `[aprendiz pertenece a la ficha]` sigue; `[5b: aprendiz matriculado en otra ficha]` bloquea el registro.
  5. **¿Ya había registrado asistencia en esa misma clase? (`CU-05`)** → `[sin registro previo]` pasa a guardar; `[6b: ya existe asistencia en esta sesión]` bloquea el duplicado y muestra el recibo anterior.
- **Actividades en paralelo (barra de bifurcación `Fork` y unión `Join`):** Cuando todas las validaciones salen bien, el sistema hace dos cosas al mismo tiempo: por un lado **guarda la asistencia (como `PRESENTE` o `[7a: TARDANZA]` si pasó el tiempo de tolerancia) y genera el comprobante `REC-*` (`CU-06`)**, y al mismo tiempo **actualiza el contador de asistentes en la pantalla del instructor**. Luego ambas ramas se unen en la barra `Join` y termina el proceso.

![Diagrama de Actividades 1 - CU-04](./01-diagrama-actividades-qr.png)

---

## 2. Diagrama de Actividades 2: `CU-07 · Registrar o corregir asistencia manualmente`

### Cómo está organizado este diagrama:
- **Calles (columnas):** Tiene 2 calles: **Instructor** y **Sistema de Asistencia SENA**.
- **Decisiones con condiciones entre corchetes `[...]` (coinciden con la plantilla extendida de `CU-07`):**
  1. **¿La sesión se puede editar?** → `[sesión habilitada]` muestra la lista del curso; `[3b: periodo cerrado o instructor no asignado]` no deja editar.
  2. **¿El aprendiz ya tenía asistencia marcada antes?** → `[sin registro previo]` crea el registro manual nuevo; `[4a: ya tenía registro -> modo corrección auditable]` actualiza el estado guardando quién lo corrigió.
  3. **¿Qué estado eligió el instructor?** → `[estado en PRESENTE, TARDANZA o AUSENTE]` pide una observación normal; `[5a: estado == EXCUSADO (Extiende a CU-08)]` pide además los datos del soporte o incapacidad médica.
  4. **¿Escribió la observación y el soporte obligatorio?** → `[justificación completa y válida]` guarda el cambio y actualiza los totales; `[6b: observación vacía o excusa sin soporte]` muestra alerta para que no quede en blanco.
- **Sobre concurrencia:** En este segundo proceso todo ocurre paso por paso en orden, así que no hay tareas en paralelo ni barra de bifurcación.

![Diagrama de Actividades 2 - CU-07](./01-diagrama-actividades-manual.png)
