# B5. Acta de Validación de la Propuesta Técnica con la Contraparte

- **Código de acta:** `ACT-VAL-NUVORA-001`
- **Fecha de la reunión:** `2026-12-01` *(anterior a la fecha límite de entrega del sábado 5 de diciembre de 2026)*
- **Hora y duración:** `19:00 – 19:45` (45 minutos: 10 min de presentación `B4` + 35 min de validación, objeciones y acuerdos)
- **Medio:** Sesión de validación técnica (ambiente formativo / revisión documentada del repositorio)
- **Proyecto evaluado:** Propuesta Técnica **Nuvora v1.0** — Centro Comercial San Pedro Plaza (Variante A)

---

## 1. Participantes (Identificados por usuario de GitHub / rol, sin datos personales reales)

| Rol en la reunión | Identificación | Función en la validación |
| :--- | :---: | :--- |
| **Proponente (Autora de la propuesta)** | `@paulaclaros` | Presentó la propuesta v1.0 (`B3`), el comparativo de proveedores (`B1`), el presupuesto (`B2`) y el ANS (`B6`). |
| **Contraparte (Cliente / Par evaluador externo)** | `Contraparte — Representante Administración San Pedro Plaza (Par Evaluador ADSO Ficha 3413974)` | Actuó como contraparte comercial y técnica, formuló 5 sugerencias/objeciones y confirmó por escrito los acuerdos de ajuste. |

---

## 2. Registro y Clasificación de Sugerencias / Objeciones del Cliente (5 Sugerencias)

Todas las observaciones de la contraparte fueron convertidas en **requisitos verificables**, clasificadas (`Aceptada`, `Negociada`, `Rechazada`), priorizadas y cuantificadas en costo y plazo:

| ID | Sugerencia u objeción planteada por la contraparte | Requisito verificable formulado | Clasificación | Prioridad | Efecto en Costo (sin IVA) | Efecto en Plazo | Justificación de la decisión |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **SUG-01** | *"Un backup cada 24 horas es muy largo para un sábado de alto flujo; si falla la nube en la tarde perderíamos las redenciones del almuerzo."* | Reducir el objetivo de punto de recuperación (`RPO`) de `24 horas` a **`<= 12 horas`** ejecutando snapshots automáticos de PostgreSQL a las `02:00` y `14:00` con retención mínima de `21 días`. | **Aceptada** | **Alta** | `+$180.000 / año` (`+$15.000/mes` almacenamiento snapshots DigitalOcean) | `0 días` | Mejora sustancialmente la continuidad operativa del centro comercial con un impacto financiero mínimo (`0,5 %` del subtotal) que cabe dentro del tope. |
| **SUG-02** | *"Los cajeros de la plazoleta rotan turnos; necesitamos una segunda jornada de capacitación el sábado para cubrir al personal de fin de semana."* | Ampliar el plan de capacitación de `1` jornada (`4 h`) a **`2` jornadas presenciales** (`8 h` totales: miércoles y sábado) con lista de asistencia verificada y guía rápida plastificada en caja. | **Negociada** | **Alta** | `+$180.000` (pago único por `4 h` adicionales × `$45.000`) | `+1 día` *(tarea fuera de ruta crítica; `0 días` sobre la fecha final)* | Se negocia incorporar la segunda jornada absorbiendo el impacto con una reducción del margen comercial (`4,0 % → 3,2 %`) para no sobrepasar los `$45.000.000`. |
| **SUG-03** | *"Queremos que el visitante pueda pagar el combo por PSE y tarjeta de crédito directamente desde Nuvora dentro de este mismo presupuesto."* | Integrar una pasarela de pagos en línea (PSE y tarjetas) con dispersión automática de fondos a cada uno de los 12 locales comerciales. | **Rechazada** | **Baja (Fase 2)** | `+$9.500.000` estimados (excedería el tope en `+$9.2M`) | `+25 días hábiles` | **Rechazada con argumento técnico y presupuestal:** Contradice la exclusión de alcance del SRS (Sección 5.2), requiere cuentas recaudadoras bancarias/certificación PCI y rompe el tope máximo de `$45.000.000` de la Variante A. Se ofrece cotizarla como Fase 2 independiente. |
| **SUG-04** | *"El reporte mensual de conversión del locatario debería permitir descargarse en formato CSV además de verse en pantalla."* | Habilitar un botón de exportación `.csv` (UTF-8 delimitado por `;`) sobre la tabla del Dashboard de métricas (`RF19`) para descarga directa por el locatario. | **Aceptada** | **Media** | `$0` *(incluido dentro de las 44 h del Módulo 6 `E-07`)* | `0 días` | Es una función de bajo esfuerzo (~2 h en frontend) que eleva el valor percibido por los locatarios sin alterar costo ni plazo. |
| **SUG-05** | *"Queremos cláusula explícita de compensación en el ANS si la disponibilidad mensual baja de 99,0 %."* | Incluir en el ANS (`B6`) créditos de servicio escalonados (`5 %` del soporte mensual si la disponibilidad cae entre `98,0 %` y `98,9 %`; `10 %` si cae bajo `98,0 %`). | **Negociada** | **Media** | `$0` *(mecanismo de crédito contractual, no costo inicial)* | `0 días` | Brinda confianza al cliente manteniendo la exposición financiera acotada al valor del soporte mensual. |

---

## 3. Resumen de Parámetros Técnicos Ajustados (Antes vs. Después)

Los dos parámetros técnicos con impacto cuantificado quedan reflejados en la **Propuesta v1.1 (`B7`)**, en la pestaña **`B7_Ajuste_Presupuesto_v1_1`** del Excel ([`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx)) y en el **ANS (`B6`)**:

| # | Parámetro técnico modificado | Antes (v1.0) | Después (v1.1) | Impacto en Costo Año 1 | Impacto en Plazo | Impacto en Riesgo |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | **Frecuencia de respaldo (`RPO`) y retención de BD (`FT-SW-02` y `ANS`)** | `RPO <= 24 horas` (1 backup diario a las 02:00 a. m.), retención `14 días`. | **`RPO <= 12 horas`** (2 snapshots automáticos diarios: 02:00 y 14:00), retención **`21 días`**. | `+$180.000` en subtotal anual *(absorbido en v1.1 ajustando margen `4,0 % → 3,2 %`)* | `0 días` | Reduce a la mitad la ventana máxima de pérdida de transacciones ante un incidente en fin de semana. |
| **2** | **Cobertura de capacitación presencial en caja (`B3` Sección 6 y 10)** | `1` jornada presencial entre semana (`4 horas`). | **`2` jornadas presenciales** (miércoles + sábado, `8 horas` totales + guía rápida en caja). | `+$180.000` único en subtotal *(absorbido en v1.1 ajustando margen `4,0 % → 3,2 %`)* | `+1 día` operativo (`0 días` en la ruta crítica de 50 días) | Disminuye el riesgo operativo de errores de escaneo por rotación de cajeros en fin de semana. |

- **Precio Final Año 1 con IVA antes (v1.0):** `$44.644.833 COP` → **Precio Final Año 1 con IVA después (v1.1):** **`$44.718.430 COP`** *(diferencia neta de apenas `+$73.597 COP`, cumpliendo dentro del tope de `$45.000.000` de la Variante A)*.

---

## 4. Confirmación Escrita de la Contraparte

> *"En calidad de Contraparte Evaluadora de la propuesta técnica Nuvora (San Pedro Plaza), confirmo que se realizó la presentación ejecutiva el `2026-12-01`, que las cinco sugerencias registradas en la Sección 2 reflejan con fidelidad las observaciones y objeciones planteadas, que acepto la justificación técnica del rechazo de `SUG-03` (pasarela de pagos fuera de alcance v1.0) y apruebo la emisión de la versión ajustada **v1.1** por un valor total Año 1 de **`$44.718.430 COP` (IVA incluido)** con `RPO <= 12 h` y 2 jornadas de capacitación."*

- **Firma Proponente:** `@paulaclaros` · Fecha: `2026-12-01`
- **Confirmación Contraparte:** `Contraparte — Representante Administración San Pedro Plaza (Par Evaluador ADSO Ficha 3413974)` · Fecha: `2026-12-01`
