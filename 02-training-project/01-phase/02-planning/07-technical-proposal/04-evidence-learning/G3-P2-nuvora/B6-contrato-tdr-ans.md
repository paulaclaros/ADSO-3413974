# B6. Lista de Verificación para Contrato, Matriz de Términos de Referencia (TDR) y ANS

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Centro Comercial San Pedro Plaza (Variante A · Actualizado a v1.1)

---

## 1. Lista de Verificación de Información Necesaria para el Contrato (14 Elementos)

Cumple el mínimo de 10 elementos exigidos por el Criterio `C7(a)` de `Rubricas_G3.md`, indicando exactamente en qué sección de la propuesta (`B3` / `B7`) se satisface cada cláusula:

| # | Elemento contractual obligatorio | ¿Incluido? | Sección de la propuesta donde se cumple y detalle verificable |
| :---: | :--- | :---: | :--- |
| **1** | **Identificación de las partes** (Proponente y Cliente) | **Sí** | Encabezado de `B3` y `B7`: Equipo Proponente Nuvora (`@paulaclaros` / Ficha 3413974) y Cliente (Administración Centro Comercial San Pedro Plaza — 1 sede). |
| **2** | **Objeto del contrato** | **Sí** | `B3` Sección 1 (Resumen Ejecutivo): Desarrollo, despliegue en nube, entrega de 2 tabletas validadoras, 1 portátil de soporte, capacitación y soporte 12 meses de la plataforma Nuvora. |
| **3** | **Alcance detallado (inclusiones y exclusiones)** | **Sí** | `B3` Sección 3 (3.1 Inclusiones: 6 módulos `RF01`-`RF20`; 3.2 Exclusiones: pasarelas de pago, domicilios, ERP cerrados, beacons; 3.3 Supuestos). |
| **4** | **Valor total del contrato e impuestos (IVA)** | **Sí** | `B3` Sección 8, `B2` y `B7`: Valor Año 1 v1.1 **`$44.718.430 COP` IVA incluido** (`$37.578.512` sin IVA + `$7.139.917` IVA 19 %); renovación anual Año 2 y 3 por `$11.165.175` + ajuste snapshots. |
| **5** | **Forma e hitos de pago** | **Sí** | `B3` Sección 11: Pagos contra entregables verificados en 4 hitos (`30 %` H1, `30 %` H2, `25 %` H3 y `15 %` H4). |
| **6** | **Plazos de ejecución y cronograma** | **Sí** | `B3` Sección 6 y `B2` (`B3_EDT_Ruta_Critica`): `50 días hábiles` (`10 semanas`, 4 Sprints) con ruta crítica de 8 tareas. |
| **7** | **Entregables verificables** | **Sí** | `B3` Secciones 3, 5 y 6: Plataforma desplegada en HTTPS, código/documentación técnica, 2 tabletas `FT-HW-01`, 1 portátil `FT-HW-02`, actas de pruebas y 2 jornadas de capacitación (`B7`). |
| **8** | **Criterios de aceptación** | **Sí** | `G3-P1/A2` (métodos de verificación de las 4 fichas) y `B3` Sección 6 (`T10` y `T12`): pruebas E2E aprobadas, latencia caja `<= 1,5 s` con 15 concurrentes y `0` dobles redenciones. |
| **9** | **Garantías de software y hardware** | **Sí** | `B3` Sección 10: `6 meses` de garantía correctiva de software y `12 meses` de garantía directa de hardware con factura electrónica en Colombia. |
| **10** | **Propiedad intelectual y titularidad** | **Sí** | `B3` Sección 11 y `G3-P1/A4`: Licencia comercial perpetua de uso no exclusiva para 1 sede; derechos morales del equipo desarrollador; registro ante DNDA (Ley 23/1982 y Decisión 351/1993). |
| **11** | **Confidencialidad y protección de datos personales** | **Sí** | `B3` Sección 11 y `G3-P1/A3`: Cláusula de reserva comercial y cumplimiento estricto de Ley 1581 de 2012 y Decreto 1074 de 2015 (autorización expresa y seguridad `bcrypt` + `TLS 1.3`). |
| **12** | **Acuerdo de Niveles de Servicio (ANS)** | **Sí** | `B3` Sección 10, `B6` Sección 3 y `B7`: 4 métricas cuantitativas (`99,0 %` disponibilidad, `<= 1,5 s` caja, `RPO <= 12 h`, `RTO <= 2 h`) con créditos de servicio. |
| **13** | **Causales de terminación y control de cambios** | **Sí** | `B3` Sección 11 y `B7`: Terminación por mutuo acuerdo o incumplimiento grave tras aviso de 15 días hábiles; todo cambio de alcance se aprueba mediante acta de control de cambios como `B5`. |
| **14** | **Vigencia de la oferta y duración contractual** | **Sí** | `B3` Sección 12: Oferta válida por `30 días calendario` (`2026-12-01` al `2026-12-31`); contrato inicial de `12 meses` renovable a `36 meses`. |

---

## 2. Matriz de Cumplimiento de Términos de Referencia — TDR (8 Requisitos)

Evaluación frente a los **8 requisitos técnicos y comerciales** de los Términos de Referencia simulados del cliente (Centro Comercial San Pedro Plaza — Variante A):

| ID TDR | Requisito de los Términos de Referencia del Cliente | Estado | Evidencia en nuestra propuesta (`G3-P1` y `G3-P2`) |
| :---: | :--- | :---: | :--- |
| **TDR-01** | Soportar mínimo `60` usuarios piloto y `15` usuarios concurrentes en hora pico en `1` sede sin degradación de servicio. | **Cumple** | `A2 (FT-SW-01)`, `A5` (parámetro 1) y prueba de carga `T10` en `B3`. |
| **TDR-02** | Garantizar validación de cupones QR en caja en `<= 1,5 segundos` impidiendo redención duplicada. | **Cumple** | `A2 (FT-SW-01)`, `B3` Sección 4 (`SELECT FOR UPDATE` en PostgreSQL) y `ANS-02`. |
| **TDR-03** | Proveer especificaciones neutrales sin exigir marcas comerciales y comparar al menos 3 proveedores reales en nube y tabletas. | **Cumple** | `A1`, `A2` (0 marcas exigidas) y `B1` (3 proveedores reales en Nube y 3 en Tabletas con TCO 36m). |
| **TDR-04** | Cumplir la normatividad colombiana vigente de datos personales (Ley 1581/2012) y derechos de autor de software (Ley 23/1982 y Decisión 351/1993). | **Cumple** | `A3` (5 referentes oficiales verificados el `2026-12-01`) y `A4` (dependencias 100 % MIT/Apache-2.0 sin conflictos). |
| **TDR-05** | Mantener el costo total del primer año (IVA incluido) igual o inferior al tope presupuestal de `$45.000.000 COP`. | **Cumple** | `B2` (`$44.644.833` en v1.0) y `B7` (**`$44.718.430`** en v1.1 con ajustes incorporados). |
| **TDR-06** | Garantizar recuperación ante fallas con `RPO <= 12 horas` (solicitado en validación) y `RTO <= 2 horas`. | **Cumple** | Ajustado en `B5` (`SUG-01`), reflejado en `B7` (v1.1) y garantizado en `ANS-03` y `ANS-04`. |
| **TDR-07** | Capacitar presencialmente al personal de caja tanto entre semana como en turno de fin de semana. | **Cumple** | Ajustado en `B5` (`SUG-02`) a `2` jornadas presenciales (`8 h` totales) en `B7`. |
| **TDR-08** | Permitir pagos en línea con tarjeta de crédito y PSE dentro de la misma fase piloto y el mismo presupuesto. | **No cumple** *(Excluido justificadamente)* | Rechazado con sustento técnico y financiero en `B5` (`SUG-03`) y `B3` Sección 3.2; se propone como Fase 2 opcional. |

---

## 3. Acuerdo de Niveles de Servicio — ANS (4 Métricas Medibles · Versión v1.1)

Cada métrica incluye **valor numérico objetivo**, **ventana de medición**, **fuente de medición** y **compensación por incumplimiento** (cero adjetivos vagos):

| ID | Métrica del ANS | Valor Objetivo (v1.1) | Ventana de Medición | Fuente / Herramienta de Medición | Compensación por Incumplimiento |
| :---: | :--- | :---: | :--- | :--- | :--- |
| **ANS-01** | **Disponibilidad mensual del servicio web y API Nuvora** | **`>= 99,0 %`** *(máximo `7,2 h/mes` en 24/7 o `4,2 h/mes` en horario 8:00–22:00)* | Mensual (del día 1 al último día del mes calendario) | Monitor externo de disponibilidad HTTP (`UptimeRobot` / ping cada 5 min al endpoint `/api/health`) y reporte del panel DigitalOcean. | Crédito del **`5 %`** de la mensualidad de soporte si la disponibilidad cierra entre `98,0 %` y `98,9 %`; **`10 %`** si baja de `98,0 %` (eximiendo mantenimientos programados avisados con 48 h). |
| **ANS-02** | **Tiempo de respuesta en validación y redención de cupón QR en caja** | **`<= 1,5 segundos`** *(percentil 95 — `p95`)* | Mensual (medido en franja pico comercial 11:30–14:30 y 17:00–20:00) | Logs de latencia del servidor Node.js/Next.js sobre `POST /api/cupones/redimir` auditados mensualmente. | Si el `p95` mensual supera `1,5 s` sin causa de red Wi-Fi local, plan obligatorio de optimización de índices/consultas sin costo en `5 días hábiles` y crédito del **`5 %`** del soporte mensual. |
| **ANS-03** | **Objetivo de Punto de Recuperación (`RPO`) de copias de seguridad** *(Ajustado en v1.1)* | **`<= 12 horas`** *(snapshots automáticos a las 02:00 y 14:00, retención `21 días`)* | Continua (verificación semanal automatizada) | Historial de snapshots de PostgreSQL administrado en consola DigitalOcean y registro de alertas. | Si falla una copia programada sin remediación en 12 h, ejecución de respaldo manual inmediato sin costo y crédito del **`5 %`** del soporte mensual si ocurre pérdida > 12 h. |
| **ANS-04** | **Objetivo de Tiempo de Recuperación (`RTO`) ante incidente crítico** | **`<= 2 horas`** *(desde reporte de caída total hasta restauración operativa)* | Por incidente crítico (Severidad 1 — caída total del servicio) | Bitácora de mesa de ayuda (hora de apertura del ticket vs. hora de restablecimiento verificado en `/api/health`). | Crédito del **`5 %`** de la mensualidad de soporte por cada incidente Severidad 1 que exceda las `2 horas` de recuperación (tope acumulado `20 %` mensual). |
