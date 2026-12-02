# B2. Resumen del presupuesto de software y hardware (v1.0 y v1.1)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Archivo Excel con fórmulas vivas:** [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx) *(5 pestañas: `B1_Comparativo_TCO`, `B2_Matriz_Riesgos`, `B2_Presupuesto_SW_HW`, `B7_Ajuste_Presupuesto_v1_1` y `B3_EDT_Ruta_Critica`)*

---

## 1. Presupuesto consolidado por las 6 categorías (Software y Hardware separados · Variante A)

Todas las cifras coinciden al 100 % con las fichas de `G3-P1` y el comparativo `B1`, con `TRM = $4.000 COP/USD` e `IVA = 19 %` aplicado al final sobre el precio de venta (conforme al Anexo D):

| Categoría | Tipo | Nodo / Componente del Diagrama (`B3`) | Año 1 (COP) | Año 2 (COP) | Año 3 (COP) | Total 36 Meses (COP) |
| :--- | :---: | :--- | ---: | ---: | ---: | ---: |
| **1. Talento Humano** (484 h: 444 h directas + 40 h gestión) | Software | Nodo 3 (Servidor API) + Nodo 4 (BD) + Transversal | `$20.916.000` | `$0` | `$0` | `$20.916.000` |
| **2. Licencias de Software** (Figma, Dominio `.co`, SMTP, Open Source) | Software | Nodo 3 (HTTPS/SMTP) + Nodo 5 (Estación Dev) | `$720.000` | `$540.000` | `$540.000` | `$1.800.000` |
| **3. Hardware e Infraestructura Física** (2 tabletas + 1 portátil) | Hardware | Nodo 2 (Tabletas Caja × 2) + Nodo 5 (Portátil Soporte) | `$3.900.000` | `$0` | `$0` | `$3.900.000` |
| **4. Nube y Operación** (DigitalOcean Hosting+PG + Gastos admin.) | Infra / Op | Nodo 3 (Servidor Cloud) + Nodo 4 (PostgreSQL) + Oficina | `$3.480.000` | `$3.480.000` | `$3.480.000` | `$10.440.000` |
| **5. Capacitación y Soporte** (8 h/mes + capacitación en sitio) | Servicios | Nodos 1, 2, 3 y 4 (Mesa de ayuda y operación) | `$4.320.000` | `$4.320.000` | `$4.320.000` | `$12.960.000` |
| **SUBTOTAL COSTOS (Categorías 1 a 5, sin IVA)** | — | **100 % ligado a nodos de arquitectura** | **`$33.336.000`** | **`$8.340.000`** | **`$8.340.000`** | **`$50.016.000`** |
| **6. Contingencia** (`=SUMIF` valores esperados de riesgos `R1`-`R7`) | Reserva | Transversal (`8,04 %` del subtotal Año 1 — dentro de 5 %-15 %) | `$2.680.000` | `$667.200` | `$667.200` | `$4.014.400` |
| **COSTO TOTAL BASE (Subtotal + Contingencia)** | — | — | **`$36.016.000`** | **`$9.007.200`** | **`$9.007.200`** | **`$54.030.400`** |
| **Utilidad / Margen sobre precio (`4,0 %`)** | Comercial | Fórmula declarada: `Precio = Costo / (1 - 0,04)` | `$1.500.667` | `$375.300` | `$375.300` | `$2.251.267` |
| **PRECIO DE VENTA SIN IVA** | — | — | **`$37.516.667`** | **`$9.382.500`** | **`$9.382.500`** | **`$56.281.667`** |
| **IVA (19 % aplicado al final)** | Impuesto | `= Precio de Venta sin IVA × 19 %` | `$7.128.167` | `$1.782.675` | `$1.782.675` | `$10.693.517` |
| **PRECIO DE VENTA TOTAL CON IVA — v1.0** | — | **Cumple tope Variante A (`$45.000.000`, holgura `$355.167`)** | **`$44.644.833`** | **`$11.165.175`** | **`$11.165.175`** | **`$66.975.183`** |

---

## 2. Separación de costos (Sobre Subtotal Año 1 = `$33.336.000`)

- **Software vs. Hardware vs. Infraestructura/Servicios:**
  - **Software** (Desarrollo + Licencias): `$21.636.000` (`64,9 %`)
  - **Hardware** (2 tabletas caja + 1 portátil): `$3.900.000` (`11,7 %`)
  - **Nube, Operación y Soporte**: `$7.800.000` (`23,4 %`)
- **Directos vs. Indirectos:** Directos = `$29.856.000` (`89,6 %`) · Indirectos = `$3.480.000` (`10,4 %`).
- **Únicos vs. Recurrentes:** Únicos = `$24.816.000` (`74,4 %`) · Recurrentes = `$8.520.000` (`25,6 %`).

---

## 3. Efecto de los ajustes de validación (Versión v1.1 — Pestaña `B7_Ajuste_Presupuesto_v1_1`)

Tras la reunión de validación con la contraparte ([`B5-acta-validacion.md`](./B5-acta-validacion.md)), se incorporaron 2 ajustes técnicos (+`$180.000` por snapshots cada 12 h para `RPO = 12 h` y +`$180.000` por segunda jornada de capacitación en sábado = `+$360.000` en subtotal) y se negoció ajustar el margen comercial del `4,0 %` al `3,2 %` sobre el precio para mantener la propuesta v1.1 dentro del tope de la Variante A:
- **Nuevo Subtotal v1.1 Año 1:** `$33.696.000` · **Contingencia:** `$2.680.000` · **Costo Base v1.1:** `$36.376.000`.
- **Nuevo Precio de Venta sin IVA v1.1 (`= 36.376.000 / (1 - 0,032)`):** `$37.578.512` · **IVA 19 %:** `$7.139.917`.
- **PRECIO DE VENTA FINAL CON IVA — v1.1:** **`$44.718.430 COP`** *(cumple debajo del tope de `$45.000.000` con holgura de `$281.570`)*.
