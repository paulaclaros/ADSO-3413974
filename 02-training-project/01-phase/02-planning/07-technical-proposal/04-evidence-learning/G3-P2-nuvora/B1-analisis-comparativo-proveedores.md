# B1. Análisis comparativo de proveedores y TCO a 36 meses

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Hoja de cálculo con fórmulas de matrices y TCO:** [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx) *(pestaña `B1_Comparativo_TCO`)*
- **Convenciones:** Precios en pesos colombianos (`COP`) sin IVA, `TRM = $4.000 COP/USD`, fecha de consulta pública `2026-12-01`.

---

## 1. Categoría 1: Servicio de Alojamiento Web en Nube + PostgreSQL Administrado (comparado contra `FT-SW-02`)

Todas las alternativas se comparan exactamente bajo la misma especificación mínima de `FT-SW-02` (`>= 2 vCPU`, `>= 4 GB RAM`, `>= 40 GB SSD`, `>= 500 GB/mes` de tráfico, `>= 99,0 %` SLA y backups automáticos):

| Alternativa real | Especificación equivalente a `FT-SW-02` | Costo mensual USD / COP (sin IVA) | Enlace oficial y fecha de consulta |
| :--- | :--- | :---: | :--- |
| **1A. DigitalOcean** *(Recomendada)* | App/Droplet Linux 2 vCPU, 4 GB RAM, 80 GB SSD + Managed PostgreSQL 16 Basic (backups diarios y TLS) | `$35 USD/mes` (`$140.000 COP/mes`) | `https://www.digitalocean.com/pricing` · Consulta: `2026-12-01` |
| **1B. AWS Lightsail** *(Mejor descartada)* | Instancia Linux 2 vCPU, 4 GB RAM, 80 GB SSD (`$20 USD`) + Managed PostgreSQL (`$15 USD`) + Snapshots/red (`$10 USD`) | `$45 USD/mes` (`$180.000 COP/mes`) | `https://aws.amazon.com/lightsail/pricing/` · Consulta: `2026-12-01` |
| **1C. Google Cloud Platform (GCP)** *(Descartada)* | Compute Engine `e2-medium` (2 vCPU, 4 GB) + Cloud SQL PostgreSQL + disco SSD 40 GB + IP estática | `$58 USD/mes` (`$232.000 COP/mes`) | `https://cloud.google.com/pricing` · Consulta: `2026-12-01` |

### Matriz de evaluación ponderada — Categoría 1 (Pesos suman 100 %)

| Criterio de evaluación | Peso | DigitalOcean (1A) | AWS Lightsail (1B) | Google Cloud (1C) | Justificación de puntajes (escala 0 a 100) |
| :--- | :---: | :---: | :---: | :---: | :--- |
| Cumplimiento técnico de ficha `FT-SW-02` | `30 %` | `95` | `92` | `95` | Los 3 cumplen 2 vCPU/4 GB y PostgreSQL gestionado; AWS Lightsail limita ajustes avanzados en plan básico. |
| Costo Total de Propiedad (TCO) a 36 meses | `25 %` | `96` | `80` | `62` | DigitalOcean ofrece tarifa plana predecible sin cobros sorpresa por salida de red; GCP resulta 65 % más costoso. |
| SLA, soporte y claridad de facturación | `20 %` | `88` | `92` | `90` | AWS y GCP tienen SLA de `99,9 %` con respaldo global; DigitalOcean garantiza `99,99 %` en cómputo con facturación sencilla. |
| Facilidad de administración (equipo de 3 dev) | `15 %` | `95` | `84` | `72` | DigitalOcean permite despliegue directo desde GitHub en minutos; IAM y redes de GCP exigen mayor curva de aprendizaje. |
| Seguridad, backups diarios y TLS 1.3 | `10 %` | `92` | `94` | `96` | Los 3 incluyen cifrado TLS, backups diarios automatizados y centros de datos certificados ISO 27001 / SOC 2. |
| **PUNTAJE FINAL PONDERADO** | **`100 %`** | **`93,55`** | **`88,00`** | **`82,40`** | **Ganadora: DigitalOcean (`93,55 pts`)** |

### TCO a 36 meses — Categoría 1 (con fórmulas en `B2-presupuesto-nuvora.xlsx`)

| Rubro completo de TCO (36 meses, sin IVA) | DigitalOcean (Recomendada) | AWS Lightsail (Mejor descartada) | Diferencia / Ahorro |
| :--- | ---: | ---: | ---: |
| Adquisición / configuración inicial de entorno cloud | `$400.000` | `$600.000` | `$200.000` |
| Suscripción Hosting + PostgreSQL gestionado (36 meses) | `$5.040.000` | `$6.480.000` | `$1.440.000` |
| Operación: Dominio `.co` (3 años) + Correo SMTP (36 meses) | `$1.080.000` | `$1.080.000` | `$0` |
| Soporte técnico proporcional de infraestructura (36 meses) | `$1.800.000` | `$2.160.000` | `$360.000` |
| Capacitación en administración del panel cloud (único) | `$200.000` | `$350.000` | `$150.000` |
| **TOTAL TCO 36 MESES — CATEGORÍA 1** | **`$8.520.000`** | **`$10.670.000`** | **`$2.150.000` de ahorro** |

- **Recomendación y razón del descarte:** Se recomienda **DigitalOcean** porque cumple al 100 % la ficha `FT-SW-02`, obtiene el puntaje más alto (`93,55`) y ahorra **`$2.150.000 COP`** en TCO a 36 meses frente a la mejor descartada (**AWS Lightsail**), evitando la complejidad innecesaria de **Google Cloud** para 1 sola sede de 60 usuarios.

---

## 2. Categoría 2: Tabletas Validadoras de Cupones QR en Caja — 2 Unidades (comparado contra `FT-HW-01`)

Todas las alternativas se comparan para la misma cantidad (**2 unidades nuevas**) y especificaciones mínimas de `FT-HW-01` (`>= 8"`, cámara `>= 8 MP`, `>= 4 GB RAM`, `>= 64 GB`, Wi-Fi 5, `>= 5.000 mAh`, Android 12+):

| Alternativa real | Especificación equivalente a `FT-HW-01` | Precio unitario / 2 unid. (COP sin IVA) | Enlace público y fecha de consulta |
| :--- | :--- | :---: | :--- |
| **2A. Lenovo Tab M9 / M11 (4 GB / 64 GB)** *(Recomendada)* | Pantalla 9"-11", cámara 8 MP AF, 4 GB RAM, 64 GB, Wi-Fi 5, 5.100 mAh, Android 13, garantía 12m Colombia | `$650.000` c/u (`$1.300.000` × 2) | `https://www.alkosto.com` · Consulta: `2026-12-01` |
| **2B. Samsung Galaxy Tab A9 (4 GB / 64 GB)** *(Mejor descartada)* | Pantalla 8,7", cámara 8 MP AF, 4 GB RAM, 64 GB, Wi-Fi 5, 5.100 mAh, Android 13, garantía 12m Colombia | `$740.000` c/u (`$1.480.000` × 2) | `https://www.alkosto.com` · Consulta: `2026-12-01` |
| **2C. Xiaomi Redmi Pad SE 8.7 (4 GB / 64 GB)** *(Descartada)* | Pantalla 8,7", cámara 8 MP, 4 GB RAM, 64 GB, Wi-Fi 5, 6.650 mAh, Android 14, garantía distribuidor | `$690.000` c/u (`$1.380.000` × 2) | `https://www.mercadolibre.com.co` · Consulta: `2026-12-01` |

### Matriz de evaluación ponderada — Categoría 2 (Pesos suman 100 %)

| Criterio de evaluación | Peso | Lenovo Tab (2A) | Samsung Tab A9 (2B) | Xiaomi Redmi (2C) | Justificación de puntajes |
| :--- | :---: | :---: | :---: | :---: | :--- |
| Cumplimiento técnico de ficha `FT-HW-01` | `30 %` | `94` | `96` | `92` | Los 3 cumplen todos los mínimos; Samsung destaca levemente en procesador. |
| Costo Total de Propiedad (TCO) a 36 meses | `25 %` | `96` | `82` | `88` | Lenovo ofrece el menor costo de compra y accesorios para las 2 cajas piloto. |
| Garantía directa en Colombia y soporte en Neiva | `20 %` | `92` | `95` | `76` | Lenovo y Samsung tienen amplia red de garantía en grandes superficies locales; Xiaomi depende de envío a distribuidor. |
| Ergonomía en mostrador y enfoque de cámara QR | `15 %` | `92` | `94` | `86` | Pantalla clara y autoenfoque ágil para lectura en plazoleta iluminada. |
| Autonomía de batería en jornada comercial | `10 %` | `90` | `90` | `96` | Todas superan las 8 h continuas; Xiaomi destaca por 6.650 mAh. |
| **PUNTAJE FINAL PONDERADO** | **`100 %`** | **`93,40`** | **`91,40`** | **`87,30`** | **Ganadora: Lenovo Tab M9/M11 (`93,40 pts`)** |

### TCO a 36 meses — Categoría 2 (2 unidades, sin IVA)

| Rubro completo de TCO (36 meses, sin IVA) | Lenovo Tab (Recomendada) | Samsung Tab A9 (Mejor descartada) | Diferencia / Ahorro |
| :--- | ---: | ---: | ---: |
| Adquisición 2 unidades nuevas con factura legal | `$1.300.000` | `$1.480.000` | `$180.000` |
| Licenciamiento SO móvil (Android OEM incluido) | `$0` | `$0` | `$0` |
| Operación: fundas protectoras, cargadores y energía (36m) | `$180.000` | `$200.000` | `$20.000` |
| Soporte y mantenimiento preventivo físico (36m) | `$240.000` | `$240.000` | `$0` |
| Capacitación de escaneo QR a cajeros (único) | `$180.000` | `$180.000` | `$0` |
| **TOTAL TCO 36 MESES — CATEGORÍA 2** | **`$1.900.000`** | **`$2.100.000`** | **`$200.000` de ahorro** |

- **Recomendación y razón del descarte:** Se selecciona **Lenovo Tab M9/M11** (`93,40 pts`) por ofrecer el mejor equilibrio entre cumplimiento técnico de `FT-HW-01`, garantía directa en grandes superficies de Neiva y menor TCO a 36 meses (`$1.900.000` vs. `$2.100.000` de **Samsung Galaxy Tab A9**, que se descarta por mayor sobrecosto sin ganancia funcional relevante para lectura QR; y se descarta **Xiaomi** por menor agilidad de garantía local).
