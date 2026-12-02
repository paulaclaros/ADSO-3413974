# B7. Propuesta Técnica Ajustada — Plataforma Nuvora (Versión 1.1)

- **Proponente (GitHub):** `@paulaclaros` (Equipo Nuvora — Ficha 3413974 ADSO)
- **Versión del documento:** **`v1.1`** *(versión definitiva posterior a la validación con la contraparte)*
- **Fecha de emisión:** `2026-12-01`
- **Documento base que actualiza:** [`B3-propuesta-tecnica-v1.0.md`](./B3-propuesta-tecnica-v1.0.md)
- **Soporte de acuerdos:** [`B5-acta-validacion.md`](./B5-acta-validacion.md) y pestaña `B7_Ajuste_Presupuesto_v1_1` de [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx)

---

## 1. Control de Cambios (v1.0 → v1.1)

| Versión | Fecha | Responsable | Secciones / Documentos Actualizados | Descripción exacta de cambios aplicados |
| :---: | :---: | :---: | :--- | :--- |
| `v1.0` | `2026-12-01` | `@paulaclaros` | `B3` (Secciones 1 a 12), `B2` y `B6` | Emisión inicial de la propuesta técnica y económica de Nuvora para San Pedro Plaza (Variante A, `$44.644.833` con IVA, `RPO 24 h`, 1 jornada de capacitación). |
| **`v1.1`** | **`2026-12-01`** | **`@paulaclaros`** | `B3` (Secc. 1, 5, 6, 8, 10, 11), `B2` (pestaña `B7_Ajuste_Presupuesto_v1_1`) y `B6` (TDR y `ANS-01` a `ANS-04`) | **1.** Se ajusta el parámetro técnico de backups de **`RPO 24 h` a `RPO 12 h`** (2 snapshots diarios + retención `21 días`, `SUG-01`).<br>**2.** Se amplía la capacitación presencial de **`1` a `2` jornadas** incluyendo turno de sábado (`SUG-02`).<br>**3.** Se añade botón de exportación `.csv` en el Dashboard del locatario sin costo (`SUG-04`).<br>**4.** Se incorporan créditos de servicio explícitos en el ANS (`SUG-05`).<br>**5.** Se recalcula el presupuesto v1.1 reduciendo el margen sobre precio de `4,0 %` a `3,2 %` para cerrar en **`$44.718.430 COP` con IVA** (debajo del tope `$45.000.000`).<br>**6.** Se ratifica el rechazo técnico de `SUG-03` (pagos PSE/tarjetas) dejándolo documentado como Fase 2 opcional. |

---

## 2. Tabla de Parámetros Técnicos Modificados y Propagación Completa (Antes vs. Después)

| # | Parámetro técnico ajustado | Valor ANTES (v1.0) | Valor DESPUÉS (v1.1) | Motivo del cambio (`B5`) | Impacto en Costo (sin IVA) | Impacto en Plazo | Impacto en Riesgo | Propagación verificada |
| :---: | :--- | :--- | :--- | :--- | ---: | :---: | :--- | :--- |
| **1** | **Frecuencia de respaldo (`RPO`) y retención de BD PostgreSQL** | `RPO <= 24 h` (1 backup nocturno), retención `14 días` | **`RPO <= 12 h`** (snapshots 02:00 y 14:00), retención **`21 días`** | `SUG-01` (Aceptada): proteger las redenciones de los sábados de alta afluencia en plazoleta. | `+$180.000` / año (`$15.000/mes`) | `0 días` | Reduce en 50 % la pérdida potencial de registros ante caída crítica. | Reflejado en `B7`, `B2` (`B7_Ajuste_Presupuesto_v1_1`) y `B6` (`ANS-03`). |
| **2** | **Cobertura de capacitación presencial a cajeros y locatarios** | `1` jornada entre semana (`4 horas`) | **`2` jornadas presenciales** (miércoles + sábado, `8 horas` + guía rápida) | `SUG-02` (Negociada): cubrir rotación de turnos de cajeros de fin de semana. | `+$180.000` único (`4 h × $45.000`) | `+1 día` operativo (`0 días` en ruta crítica) | Mitiga errores de escaneo QR en caja durante picos de sábado. | Reflejado en `B7`, `B2` (`B7_Ajuste_Presupuesto_v1_1`) y `B6` (`TDR-07`). |

### Sugerencia rechazada con argumento técnico (`SUG-03`)
- **Solicitud de la contraparte:** Incluir pasarela de pagos en línea (PSE y tarjetas de crédito) dentro de la Fase 1 y del mismo tope de `$45.000.000`.
- **Argumento técnico y financiero del rechazo:** 1) Viola la delimitación de alcance del SRS v2.0 (Sección 5.2), donde el cobro permanece en la caja del local; 2) requiere contratación de cuentas recaudadoras con NIT, comisiones bancarias por transacción y auditoría de seguridad de pagos (`PCI-DSS`); y 3) elevaría el proyecto en aproximadamente `+$9.500.000` y `+25 días hábiles`, sobrepasando el tope presupuestal de la Variante A. Queda registrada como propuesta independiente para una futura **Fase 2**.

---

## 3. Presupuesto Definitivo Actualizado — Versión 1.1 (Coherente con `B2-presupuesto-nuvora.xlsx`)

| Concepto financiero (Año 1 — Variante A) | Versión v1.0 (COP) | Variación Acta `B5` | Versión Definitiva v1.1 (COP) |
| :--- | ---: | ---: | ---: |
| Subtotal costos base (Categorías 1 a 5, sin IVA) | `$33.336.000` | `+$360.000` *(Ajuste 1 + Ajuste 2)* | **`$33.696.000`** |
| Reserva de contingencia (`7` riesgos `R1`-`R7`) | `$2.680.000` | `$0` | **`$2.680.000`** (`7,95 %`) |
| **Costo Total Base (Subtotal + Contingencia)** | **`$36.016.000`** | **`+$360.000`** | **`$36.376.000`** |
| Margen sobre el precio (`4,0 %` → `3,2 %` negociado) | `$1.500.667` | `-$298.155` | **`$1.202.512`** |
| **Precio de Venta sin IVA (`Costo / (1 - Margen)`)** | **`$37.516.667`** | **`+$61.845`** | **`$37.578.512`** |
| IVA (`19 %` al final sobre Precio de Venta sin IVA) | `$7.128.167` | `+$11.750` | **`$7.139.917`** |
| **PRECIO DE VENTA FINAL AÑO 1 CON IVA (v1.1)** | **`$44.644.833`** | **`+$73.597`** | **`$44.718.430`** *(Cumple tope `$45.000.000`)* |

---

## 4. Hitos de Pago Actualizados (v1.1 — Total `$44.718.430 COP` IVA incluido)

1. **Hito H1 (30 % — Firma contrato y SRS aprobado):** `$13.415.529 COP`
2. **Hito H2 (30 % — Catálogo, filtro presupuesto y motor QR):** `$13.415.529 COP`
3. **Hito H3 (25 % — Pruebas carga/antifraude y 2 tabletas):** `$11.179.608 COP`
4. **Hito H4 (15 % — Despliegue `RPO 12 h`, 2 jornadas capacitación y cierre):** `$6.707.764 COP`

*(Todas las demás cláusulas de arquitectura, equipo de 3 integrantes, cronograma de `50 días hábiles` con ruta crítica `T01→T02→T04→T06→T08→T10→T11→T12`, garantías, propiedad intelectual y vigencia de 30 días de [`B3-propuesta-tecnica-v1.0.md`](./B3-propuesta-tecnica-v1.0.md) permanecen vigentes e integradas en esta versión **v1.1**).*
