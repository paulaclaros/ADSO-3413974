# B3. Propuesta Técnica — Plataforma Nuvora (Versión 1.0)

**Ecosistema Digital de Promociones, Directorio Interactivo y Plazoleta de Comidas para el Centro Comercial San Pedro Plaza (Neiva, Huila)**

- **Proponente (GitHub):** `@paulaclaros` (Equipo Nuvora — Ficha 3413974 ADSO)
- **Cliente / Destinatario:** Administración y Locatarios Piloto — Centro Comercial San Pedro Plaza (1 sede)
- **Versión del documento:** `v1.0` · **Fecha:** `2026-12-01`
- **Escenario / Variante:** **Variante A** (`60 usuarios piloto`, `15 usuarios concurrentes pico`, `1 sede`, `99,0 % disponibilidad mensual`, `tope Año 1 $45.000.000 COP`)

---

## 1. Resumen Ejecutivo

Esta propuesta técnica y económica presenta la solución de software **Nuvora** (aplicación web responsiva / PWA), diseñada para modernizar la divulgación de promociones y la experiencia gastronómica en el **Centro Comercial San Pedro Plaza**. La solución resuelve tres problemas comprobados en el levantamiento de campo: el desconocimiento de ofertas del día (`82,9 %` de los visitantes), el desperdicio del volanteo impreso (`88,6 %` lo desecha) y la falta de control en caja para medir el retorno de cada promoción.

La entrega comprende el desarrollo integral de **6 módulos funcionales** (`RF01` a `RF20`), infraestructura gestionada en la nube (**DigitalOcean** con PostgreSQL 16), **2 tabletas validadoras QR** para locales piloto (`FT-HW-01`), **1 portátil de soporte** (`FT-HW-02`), capacitación y **12 meses de soporte técnico** garantizando respuesta en caja `<= 1,5 segundos` y disponibilidad `>= 99,0 %` mensual.

- **Duración total del proyecto:** `50 días hábiles` (`10 semanas`, organizados en `4 Sprints Scrum`).
- **Precio de Venta Total Año 1 (con contingencia, margen 4,0 % e IVA 19 %):** **`$44.644.833 COP`** *(cumple debajo del tope de `$45.000.000 COP` de la Variante A)*.
- **Inversión proyectada total a 36 meses (con IVA):** **`$66.975.183 COP`**.

---

## 2. Entendimiento de la Necesidad

Durante el levantamiento de información en la plazoleta de comidas (Piso 2), pasillo principal y entrada peatonal del Centro Comercial San Pedro Plaza (35 visitantes encuestados, 4 administradores de locales y 2 cajeros), se evidenciaron las siguientes brechas operativas:

1. **Publicidad ineficiente y costosa:** Los locales gastan entre `$180.000` y `$250.000` mensuales en volantes de papel que el **`88,6 %` de los visitantes desecha** en minutos, sin dejar registro de cuántas ventas produjo cada oferta.
2. **Horas muertas sin capacidad de reacción:** Entre martes y jueves (2:30 p. m. a 5:30 p. m.) el tráfico de la plazoleta cae drásticamente y los locatarios carecen de un canal instantáneo para lanzar *"ofertas relámpago"* visibles a quienes ya caminan dentro del centro comercial.
3. **Fricción por presupuesto del visitante:** El **`77,1 %` de los visitantes** (especialmente estudiantes universitarios y empleados del sector bancario) decide su almuerzo según un monto fijo disponible (`$16.000` a `$20.000`) y pierde tiempo recorriendo local por local.
4. **Riesgo de conflicto y demora en caja:** Los cajeros necesitan validar un descuento digital en menos de 3 segundos (`<= 1,5 s` en nuestra meta técnica `RNF01`) con respuesta visual inequívoca (verde: *Válido* / rojo: *Ya utilizado o vencido*) que impida el uso duplicado.

---

## 3. Alcance del Proyecto (Inclusiones, Exclusiones y Supuestos)

### 3.1 Inclusiones (MVP v1.0)
- **Módulo 1 (`RF01`-`RF04`):** Registro ligero de visitantes con autorización Ley 1581, autenticación JWT por 4 roles (`Visitante`, `Locatario`, `Cajero`, `Superadmin`), recuperación de clave vía SMTP y gestión de perfil de local.
- **Módulo 2 (`RF05`-`RF08`):** Directorio interactivo de San Pedro Plaza por categorías, fichas de menú digital con precios reales, búsqueda por texto libre y **Filtro Inteligente por Presupuesto en COP**.
- **Módulo 3 (`RF09`-`RF12`):** Creación de promociones, parametrización de franjas horarias (*Ofertas Relámpago*), control de estados (`BORRADOR`, `ACTIVA`, `PAUSADA`, `AGOTADA`, `VENCIDA`) y tope máximo de cupos diarios.
- **Módulo 4 (`RF13`-`RF15`):** Emisión de cupones QR criptográficos únicos (`crypto.randomBytes`), límite de 1 cupón por promoción cada 24 h (`RN-01`), ventana de vigencia de 2 horas (`RN-02`) y billetera personal *"Mis Cupones"*.
- **Módulo 5 (`RF16`-`RF18`):** Pantalla rápida de caja (cámara QR + código manual), validación horaria en el servidor PostgreSQL (`RN-05`), verificación de pertenencia al local (`RN-07`) y redención atómica contra doble uso (`SELECT FOR UPDATE`, `RN-04`).
- **Módulo 6 (`RF19`-`RF20`):** Dashboard de conversión por local (vistas, emitidos, redimidos y `%` de conversión) y bitácora inmutable `auditoria_logs`.
- **Infraestructura y Hardware:** Aprovisionamiento en nube **DigitalOcean**, dominio `.co` con `HTTPS/TLS 1.3`, entrega de **2 tabletas validadoras (`FT-HW-01`)**, **1 portátil de soporte (`FT-HW-02`)** y capacitación.

### 3.2 Exclusiones Justificadas (Fuera de Alcance v1.0)
1. **Pasarelas de pago en línea (Wompi, PayU, PSE, tarjetas):** El cobro se realiza directamente en la caja del local; excluir pasarelas evita comisiones financieras y certificaciones PCI/bancarias.
2. **Servicio de domicilios y geolocalización urbana:** Nuvora capitaliza el tráfico presencial dentro de San Pedro Plaza sin logística de mensajeros.
3. **Integración con ERP cerrados de grandes cadenas (SAP/Oracle):** No existen APIs abiertas para un proyecto piloto.
4. **Balizas físicas Bluetooth Beacons y taquilla de cine:** Excluidos por costo de hardware adicional y foco del MVP.

### 3.3 Supuestos Operativos
- La administración y los 12 locatarios piloto entregan logos, menús y precios durante el Sprint 1.
- El centro comercial dispone de red Wi-Fi comercial operativa en la plazoleta de comidas.
- TRM fija de referencia `$4.000 COP/USD` y tarifa de IVA del `19 %` (Anexo D).

---

## 4. Solución y Arquitectura del Sistema

Nuvora se implementa bajo una **Arquitectura en Capas (Presentación PWA → API REST → Lógica de Negocio → Acceso a Datos Prisma ORM / PostgreSQL 16)** desplegada en **6 nodos** que integran los dispositivos de clientes/cajeros con el entorno gestionado en la nube (**DigitalOcean**):

- **Nodos de cliente (`Nodo 1` Celular Visitante, `Nodo 2` 2 Tabletas de Caja `FT-HW-01`, `Nodo 5` PC Locatarios y Portátil Soporte `FT-HW-02`):** Se comunican exclusivamente por **`HTTPS / TLS 1.3 (TCP 443)`** intercambiando cargas `REST/JSON` firmadas con `JWT`.
- **Nodo de aplicación (`Nodo 3` Servidor Cloud Node.js 22 / Next.js):** Aloja los 5 componentes desacoplados (`CompAutenticacionJWT`, `CompCatalogoFiltro`, `CompMotorCuponesQR`, `CompValidadorCaja` y `CompAnaliticaAuditoria`).
- **Nodo de datos (`Nodo 4` PostgreSQL 16 Administrado):** Aloja el esquema relacional de **11 tablas** (`roles`, `usuarios`, `locales`, `categorias`, `locales_categorias`, `productos`, `promociones`, `horarios_promocion`, `cupones`, `redenciones`, `auditoria_logs`) sobre conexión **`TLS TCP 5432`** con transacciones ACID y backups automáticos.
- **Nodo de correo (`Nodo 6` Servicio SMTP):** Envía enlaces seguros de recuperación de contraseña (`RF03`) vía **`STARTTLS TCP 587`**.

### Diagrama propio de Arquitectura y Despliegue de Nuvora
*(Fuente editable: [`B3-diagrama-arquitectura-despliegue-nuvora.drawio`](./B3-diagrama-arquitectura-despliegue-nuvora.drawio))*

![Diagrama de Arquitectura y Despliegue Nuvora](./B3-diagrama-arquitectura-despliegue-nuvora.png)

---

## 5. Especificaciones Técnicas (Remisión al Producto 1)

Las especificaciones detalladas, neutrales en marca y verificables que sustentan esta propuesta se encuentran completas en la carpeta del **Producto 1 (`../G3-P1-nuvora/`)**:
- **Formato estándar de ficha técnica (14 campos):** [`../G3-P1-nuvora/A1-formato-ficha-tecnica.md`](../G3-P1-nuvora/A1-formato-ficha-tecnica.md)
- **4 Fichas técnicas diligenciadas (`FT-SW-01`, `FT-SW-02`, `FT-HW-01`, `FT-HW-02`):** [`../G3-P1-nuvora/A2-fichas-tecnicas-diligenciadas.md`](../G3-P1-nuvora/A2-fichas-tecnicas-diligenciadas.md)
- **Referente legal y técnico (Ley 1581/2012, Decreto 1074/2015, Ley 23/1982, Decisión 351/1993, ISO/IEC 25010, Ley 1273/2009):** [`../G3-P1-nuvora/A3-referente-tecnico-normatividad.md`](../G3-P1-nuvora/A3-referente-tecnico-normatividad.md)
- **Dimensionamiento de licencias e inventario de dependencias (7 componentes y 7 librerías):** [`../G3-P1-nuvora/A4-dimensionamiento-licencias-y-dependencias.md`](../G3-P1-nuvora/A4-dimensionamiento-licencias-y-dependencias.md)
- **Estimación de capacidad técnica (`60` usuarios, `15` pico, `40 GB SSD`, `6 Mbps`, `99,0 %`, `RPO 24 h`, `RTO 2 h`):** [`../G3-P1-nuvora/A5-estimacion-condiciones-tecnicas.md`](../G3-P1-nuvora/A5-estimacion-condiciones-tecnicas.md)

---

## 6. Metodología, Cronograma (EDT de 12 Tareas) y Ruta Crítica

Se aplica la metodología ágil **Scrum** en **4 Sprints** (`50 días hábiles` / `10 semanas`) con revisiones al cierre de cada Sprint y 4 hitos contractuales (`H1` a `H4`). El cálculo completo con fórmulas vive en la pestaña `B3_EDT_Ruta_Critica` de [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx):

| ID | Tarea de la EDT (Nuvora) | Sprint | Duración (días) | Predecesora(s) | Inicio Temprano (ES) | Fin Temprano (EF) | Inicio Tardío (LS) | Fin Tardío (LF) | Holgura (`LS-ES`) | ¿Crítica? |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **T01** | Levantamiento SRS v2.0, entrevistas y acta de alcance (**Hito H1**) | S1 | `5` | — | `0` | `5` | `0` | `5` | **`0`** | **SÍ** |
| **T02** | Diseño de BD PostgreSQL (11 tablas), Prisma ORM y seguridad JWT/bcrypt | S1 | `7` | `T01` | `5` | `12` | `5` | `12` | **`0`** | **SÍ** |
| **T03** | Diseño UX/UI móvil y escritorio en Figma (guía de estilos) | S1 | `5` | `T01` | `5` | `10` | `7` | `12` | `2` | No |
| **T04** | Desarrollo Backend API REST: Autenticación y Locales/Promociones | S2 | `8` | `T02` | `12` | `20` | `12` | `20` | **`0`** | **SÍ** |
| **T05** | Desarrollo Frontend Visitante: Catálogo San Pedro y Filtro por Presupuesto | S2 | `6` | `T02, T03` | `12` | `18` | `14` | `20` | `2` | No |
| **T06** | Desarrollo Motor Cupones QR Criptográficos y Redención Atómica (**Hito H2**) | S3 | `8` | `T04` | `20` | `28` | `20` | `28` | **`0`** | **SÍ** |
| **T07** | Desarrollo Billetera "Mis Cupones" con temporizador de 2 horas | S3 | `8` | `T05` | `18` | `26` | `20` | `28` | `2` | No |
| **T08** | Interfaz Validador de Caja (cámara QR + código manual) y pruebas antifraude | S3 | `8` | `T06, T07` | `28` | `36` | `28` | `36` | **`0`** | **SÍ** |
| **T09** | Dashboard de Analítica de Conversión y Bitácora de Auditoría | S4 | `6` | `T06` | `28` | `34` | `30` | `36` | `2` | No |
| **T10** | Pruebas integrales E2E, carga (15 usuarios `< 1,5 s`) y seguridad (**Hito H3**) | S4 | `6` | `T08, T09` | `36` | `42` | `36` | `42` | **`0`** | **SÍ** |
| **T11** | Despliegue en DigitalOcean (HTTPS/TLS 1.3), backups y entrega tabletas | S4 | `4` | `T10` | `42` | `46` | `42` | `46` | **`0`** | **SÍ** |
| **T12** | Capacitación a locatarios/cajeros y cierre con acta de aceptación (**Hito H4**) | S4 | `4` | `T11` | `46` | `50` | `46` | `50` | **`0`** | **SÍ** |

- **Ruta Crítica calculada (8 tareas con holgura `0`):** **`T01 → T02 → T04 → T06 → T08 → T10 → T11 → T12`** = **`50 días hábiles`**. Cualquier retraso en estas 8 tareas desplaza la fecha final de entrega; las tareas `T03`, `T05`, `T07` y `T09` disponen de `2 días` de holgura.

---

## 7. Equipo de Trabajo y Roles (3 Integrantes)

El proyecto es ejecutado por el equipo consolidado de **3 desarrolladores** con responsabilidades claramente delimitadas (sin nombres reales en este repositorio público):

| Rol en el Equipo Nuvora | Identificación | Responsabilidades Técnicas Principales | Dedicación estimada |
| :--- | :---: | :--- | :---: |
| **1. Diseñadora UX/UI y Desarrolladora Frontend Visitante** | `@paulaclaros` | Análisis de requisitos, diseño en Figma, Home, Directorio de San Pedro Plaza, Filtro Inteligente por Presupuesto (`RF07`), Billetera *"Mis Cupones"* (`RF15`) y pruebas de usabilidad móvil. | `164 horas` |
| **2. Líder Técnico, Arquitecto Backend y DBA** | `Rol Backend / DBA` | Esquema PostgreSQL (11 tablas), Prisma ORM, autenticación JWT/`bcrypt`, generación criptográfica de QR, transacción atómica `SELECT FOR UPDATE`, despliegue cloud DigitalOcean y auditoría. | `164 horas` |
| **3. Desarrollador Frontend Locatario y Módulo Cajero** | `Rol Frontend Comercios` | Panel de administración de locales, motor de promociones y franjas horarias (`RF09`-`RF12`), Dashboard de conversión (`RF19`) e interfaz rápida del validador de caja (`RF16`-`RF18`). | `156 horas` |

---

## 8. Costos y Presupuesto (Remisión a `B2`)

El presupuesto detallado con fórmulas vivas y trazabilidad nodo por nodo se entrega en [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx) y [`B2-presupuesto-resumen.md`](./B2-presupuesto-resumen.md), siendo 100 % consistente con `G3-P1` y `B1`:
- **Subtotal Categorías 1 a 5 (Año 1, sin IVA):** `$33.336.000 COP` (`$21.636.000` Software + `$3.900.000` Hardware + `$7.800.000` Nube/Operación/Soporte).
- **Contingencia (Suma valores esperados de riesgos `R1`-`R7`):** `$2.680.000 COP` (`8,04 %` del subtotal).
- **Costo Total Base Año 1:** `$36.016.000 COP`.
- **Margen sobre precio (`4,0 %` — fórmula `Costo / (1 - 0,04)`):** `$1.500.667 COP` → **Precio de Venta sin IVA:** `$37.516.667 COP`.
- **IVA (`19 %` al final):** `$7.128.167 COP` → **PRECIO DE VENTA FINAL AÑO 1 (v1.0):** **`$44.644.833 COP`** *(dentro del tope de `$45.000.000`)*.
- **Operación Año 2 y Año 3 (con IVA):** `$11.165.175 COP/año` → **Total 36 meses:** **`$66.975.183 COP`**.

---

## 9. Matriz de Riesgos y Reserva de Contingencia (7 Riesgos)

Extraída directamente de la pestaña `B2_Matriz_Riesgos` de [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx):

| N.º | Riesgo | Causa | Probabilidad | Impacto (COP) | Valor Esperado (COP) | Respuesta | Responsable |
| :---: | :--- | :--- | :---: | ---: | ---: | :--- | :--- |
| **R1** | Retraso de locatarios piloto en entregar precios y fotos | Carga operativa en restaurantes | `25 %` | `$2.400.000` | `$600.000` | Mitigar: visitas guiadas y plantilla rápida | `@paulaclaros` |
| **R2** | Falla intermitente de Wi-Fi en plazoleta en hora pico | Saturación de red comercial | `20 %` | `$2.000.000` | `$400.000` | Mitigar: reintento automático (`RNF08`) y respaldo 4G | Backend / DBA |
| **R3** | Alza de TRM superior al 10 % en facturas de nube | Volatilidad cambiaria COP/USD | `30 %` | `$1.000.000` | `$300.000` | Aceptar con reserva cambiaria | Gestión Proyecto |
| **R4** | Intento de fraude por doble redención simultánea de QR | Dos cajeros escanean el mismo QR | `10 %` | `$4.000.000` | `$400.000` | Evitar: bloqueo `SELECT FOR UPDATE` y log | Backend / DBA |
| **R5** | Indisponibilidad temporal de 1 de los 3 desarrolladores | Incapacidad médica o cruce | `15 %` | `$3.200.000` | `$480.000` | Mitigar: código compartido y rotación Scrum | Equipo Nuvora |
| **R6** | Daño accidental o defecto de fábrica de tableta de caja | Caída en mostrador de comidas | `10 %` | `$1.300.000` | `$130.000` | Transferir: garantía 12m + funda protectora | Frontend Comercios |
| **R7** | Ajustes visuales solicitados durante el piloto | Refinamiento de identidad visual | `20 %` | `$1.850.000` | `$370.000` | Mitigar: aprobación previa en Figma | `@paulaclaros` |
| **TOTAL** | **Reserva de Contingencia (7 riesgos cubiertos)** | — | — | **`$15.750.000`** | **`$2.680.000`** | **`8,04 %` del subtotal (rango 5 %-15 %)** | — |

---

## 10. Garantías, Soporte y Niveles de Servicio (ANS)

- **Garantía de software:** `6 meses` de corrección sin costo adicional sobre defectos funcionales imputables al desarrollo a partir del acta de aceptación (`Hito H4`).
- **Garantía de hardware:** `12 meses` directa con fabricante/distribuidor en Colombia para las 2 tabletas (`FT-HW-01`) y el portátil (`FT-HW-02`), respaldada con factura electrónica.
- **Soporte técnico mensual:** `8 horas/mes` incluidas durante el Año 1 para monitoreo de infraestructura, ajustes menores y soporte a cajeros/locatarios en horario comercial (8:00 a. m. – 8:00 p. m.).
- **Acuerdo de Niveles de Servicio (ANS — detallado en `B6`):** Disponibilidad mensual `>= 99,0 %`, tiempo de respuesta en caja `<= 1,5 s`, `RPO <= 24 h` (ajustado a `12 h` en v1.1) y `RTO <= 2 h`.

---

## 11. Condiciones Comerciales y Propiedad Intelectual

- **Forma y hitos de pago (Año 1):**
  - **30 %** (`$13.393.450`) a la firma del contrato y aprobación del alcance (`Hito H1`).
  - **30 %** (`$13.393.450`) a la entrega funcional del catálogo, filtro por presupuesto y motor de cupones QR (`Hito H2`).
  - **25 %** (`$11.161.208`) tras la aprobación de las pruebas de carga/antifraude y entrega de equipos (`Hito H3`).
  - **15 %** (`$6.696.725`) a la puesta en producción, capacitación y firma del acta final (`Hito H4`).
- **Propiedad intelectual (Ley 23 de 1982 y Decisión Andina 351 de 1993):** El equipo desarrollador conserva los derechos morales inalienables y la titularidad de la plataforma base **Nuvora**, otorgando al cliente una **licencia comercial perpetua de uso no exclusiva para 1 sede** (Centro Comercial San Pedro Plaza), junto con el registro voluntario del soporte lógico ante la DNDA.
- **Confidencialidad y protección de datos (Ley 1581 de 2012 y Decreto 1074 de 2015):** Toda información de visitantes y ventas de locatarios es confidencial y de propiedad exclusiva del cliente; el proponente actúa como encargado técnico sujeto a cláusula de reserva.

---

## 12. Vigencia de la Oferta y Anexos

- **Vigencia de la propuesta:** Esta oferta técnica y comercial tiene una validez de **30 días calendario** contados a partir del `2026-12-01` (hasta el `2026-12-31`), sujeta a variaciones mayores al `10 %` en la TRM de referencia (`$4.000 COP/USD`).
- **Anexos que integran la propuesta:**
  - Anexo 1: Especificaciones Técnicas del Producto 1 (`../G3-P1-nuvora/A1` a `A6`).
  - Anexo 2: Comparativo de Proveedores y TCO 36 meses ([`B1-analisis-comparativo-proveedores.md`](./B1-analisis-comparativo-proveedores.md)).
  - Anexo 3: Libro Excel de Presupuesto, Riesgos y Ruta Crítica ([`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx)).
  - Anexo 4: Presentación Ejecutiva a la Contraparte ([`B4-presentacion-contraparte.md`](./B4-presentacion-contraparte.md)).
  - Anexo 5: Lista de Verificación de Contrato, Matriz TDR y ANS ([`B6-contrato-tdr-ans.md`](./B6-contrato-tdr-ans.md)).
