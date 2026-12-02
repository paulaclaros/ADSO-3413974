# A6. Estimación preliminar de condiciones económicas (12 y 36 meses)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Hoja de cálculo con fórmulas vivas en esta carpeta:** [`A6-estimacion-economica-nuvora.xlsx`](./A6-estimacion-economica-nuvora.xlsx)
- **Variante aplicada:** **Variante A** (`Tope primer año: $45.000.000 COP`, `TRM: $4.000 COP/USD`, `IVA: 19 % al final sobre Subtotal + Contingencia`).

---

## 1. Método de estimación de esfuerzo declarado

Se aplicó el método de **Estimación por Horas por Módulo (Bottom-Up)** descomponiendo el proyecto en **10 ítems de esfuerzo** (`E-01` a `E-10`, mínimo exigido: 8) que cubren los 6 módulos funcionales del SRS de Nuvora (`SRS_Nuvora_SanPedroPlaza.md`), diseño UX/UI en Figma, pruebas de concurrencia, despliegue/capacitación y gestión Scrum para el equipo de **3 desarrolladores** durante 4 Sprints (`484 horas` en total).

---

## 2. Resumen de cifras calculadas mediante fórmulas en el Excel (`A6-estimacion-economica-nuvora.xlsx`)

| Componente económico | Horizonte 12 Meses (COP) | Horizonte 36 Meses (COP) | Clasificación |
| :--- | ---: | ---: | :--- |
| **1. Talento Humano (Desarrollo MVP — 10 ítems, 484 h)** | `$20.916.000` | `$20.916.000` | Único (`$19.236.000` directo / `$1.680.000` indirecto) |
| **2. Licencias y Servicios en la Nube** (`A4`) | `$2.400.000` | `$6.840.000` | Directo / Recurrente |
| **3. Hardware y Equipos Piloto** (`FT-HW-01` × 2 y `FT-HW-02` × 1) | `$3.900.000` | `$3.900.000` | Directo / Único |
| **4. Operación, Soporte y Administración** | `$6.120.000` | `$18.360.000` | Recurrente (`$4.320.000` directo / `$1.800.000` indirecto al año) |
| **Subtotal de costos (sin IVA)** | **`$33.336.000`** | **`$50.016.000`** | **100 % con fórmulas `SUM` / `SUMIF`** |
| **5. Contingencia preliminar (8 % sobre subtotal)** | `$2.666.880` | `$4.001.280` | Reserva preliminar (en P2 se vincula a matriz de riesgos) |
| **Base gravable (Subtotal + Contingencia)** | **`$36.002.880`** | **`$54.017.280`** | Según Anexo D (`subtotal → contingencia → IVA`) |
| **6. IVA (19 % aplicado al final)** | `$6.840.547` | `$10.263.283` | `= Base × 19 %` |
| **TOTAL ESTIMADO CON IVA (COP)** | **`$42.843.427`** | **`$64.280.563`** | **Cumple dentro del tope Año 1 (`$45.000.000`)** |

### Clasificación por tipo de costo (sobre Subtotal Año 1 = `$33.336.000`)
- **Costos Directos:** `$29.856.000` (`89,6 %`) · **Costos Indirectos:** `$3.480.000` (`10,4 %`).
- **Costos Únicos (inversión inicial):** `$24.816.000` (`74,4 %`) · **Costos Recurrentes (operación):** `$8.520.000` (`25,6 %`).
- **Holgura frente al tope de la Variante A (`$45.000.000`):** `$2.156.573 COP` debajo del límite presupuestal.

---

## 3. Rango de error, supuestos y exclusiones

- **Rango de error declarado (estimación preliminar de fase de planeación):** **`-15 %` a `+25 %`** sobre el total estimado:
  - Escenario optimista (`-15 %` Año 1): **`$36.416.913 COP`**.
  - Escenario pesimista (`+25 %` Año 1): **`$53.554.284 COP`**.
- **Supuestos:**
  1. Se aplica una TRM única de `$4.000 COP/USD` y tarifa de IVA del `19 %` al final, siguiendo el Anexo D de `Rubricas_G3.md`.
  2. Dos computadores del equipo de 3 integrantes se aportan como recursos existentes sin costo de compra; solo se presupuesta 1 portátil nuevo de soporte/pruebas (`FT-HW-02`) y 2 tabletas validadoras (`FT-HW-01`).
  3. La red Wi-Fi comercial del Centro Comercial San Pedro Plaza ya está operativa para conectar las terminales de caja.
- **Exclusiones (coherentes con la Sección 5.2 del SRS de Nuvora):**
  1. Integración y comisiones de pasarelas de pago en línea (Wompi, PayU, PSE).
  2. Servicio de domicilios, mensajería urbana y compra de balizas Bluetooth Beacons.
  3. Integración con sistemas ERP cerrados de grandes cadenas (SAP/Oracle).
