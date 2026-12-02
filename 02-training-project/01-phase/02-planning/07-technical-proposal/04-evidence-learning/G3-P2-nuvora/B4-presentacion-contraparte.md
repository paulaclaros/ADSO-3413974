# B4. Presentación Ejecutiva a la Contraparte y Guion de Negociación (10 Diapositivas · 10 Minutos)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Centro Comercial San Pedro Plaza (Variante A)

---

## 1. Propósito de la Negociación (Preparación Estratégica antes de Presentar)

| Elemento de Negociación | Definición concreta para la reunión con la Contraparte |
| :--- | :--- |
| **Objetivo principal** | Lograr la aprobación técnica y comercial de la propuesta **Nuvora** para el piloto en 1 sede (Centro Comercial San Pedro Plaza) por **`$44.644.833 COP` (con IVA)** y plazo de `50 días hábiles`, firmando el acta de validación con ajustes acotados dentro del tope de `$45.000.000`. |
| **Posición ideal** | Cerrar el contrato con el alcance v1.0 exacto (`6` módulos, `RPO 24 h`, `1` jornada de capacitación), margen del `4,0 %` sobre el precio (`$44.644.833` con IVA) y pago `30/30/25/15`. |
| **Posición mínima aceptable (Línea roja)** | Aceptar hasta `2` mejoras operativas de bajo costo (ej. mejorar frecuencia de backups a `RPO 12 h` y agregar `1` jornada adicional de capacitación en sábado) absorbiendo parcialmente el margen (mínimo `3,0 %`), sin superar el tope de `$45.000.000` ni incluir pasarelas de pago o domicilios gratis. |
| **MAAN (Mejor Alternativa a un Acuerdo Negociado)** | Si el cliente exige agregar pasarelas de pago o rebajar el precio por debajo del costo base (`$36.016.000` sin IVA), proponer un **alcance Fase 1 reducido (solo Directorio + Cupones sin adquisición de las 2 tabletas físicas)** ahorrando `$1.547.000` con IVA, o postular el piloto a otro centro comercial aliado de Neiva bajo las mismas especificaciones neutrales. |

---

## 2. Estructura de 10 Diapositivas y Guion de 10 Minutos (Orden del Interés del Cliente)

### Diapositiva 1 · Portada y Propuesta de Valor (0:00 – 0:45)
- **Título:** **Nuvora — Más clientes en su plazoleta de comidas, cero volantes a la basura**
- **Puntos clave:** Plataforma web/PWA de promociones en tiempo real, filtro por presupuesto y cupones QR antifraude para San Pedro Plaza (1 sede piloto · 60 usuarios · 15 concurrentes).
- **Guion:** *"Buenas tardes. Hoy les presentamos Nuvora, una solución diseñada a partir de entrevistas reales en San Pedro Plaza para convertir a quienes ya caminan por el centro comercial en ventas medibles dentro de los locales."*

### Diapositiva 2 · El Problema que Hoy Cuesta Dinero a los Locales (0:45 – 1:45)
- **Datos visuales:** `82,9 %` de los visitantes no conoce las promociones del día · `88,6 %` bota los volantes impresos (`$180.000`-`$250.000/mes` perdidos por local) · `77,1 %` decide dónde almorzar según su presupuesto fijo · Horas valle martes a jueves (2:30 p. m. a 5:30 p. m.).
- **Guion:** *"Hoy los locatarios pagan volantes que 9 de cada 10 personas botan, y un estudiante con \$18.000 pierde 15 minutos mirando precios en la plazoleta. Además, ningún local sabe cuántas ventas reales trajo su publicidad."*

### Diapositiva 3 · Beneficios Directos para el Centro Comercial y Locatarios (1:45 – 2:45)
- **Beneficios:** 1) Activar *Ofertas Relámpago* en 1 minuto durante horas muertas. 2) Ahorro inmediato en impresión de volantes. 3) Validación en caja en `<= 1,5 segundos` sin hacer fila. 4) Métricas reales de conversión (*cupones emitidos vs. redimidos*).
- **Guion:** *"Con Nuvora, cada local mide exactamente cuántas personas llegaron a caja por una promoción, sin instalar apps pesadas ni pagar comisiones a pasarelas bancarias."*

### Diapositiva 4 · Cómo Funciona Nuvora en 4 Pasos (2:45 – 3:45)
- **Flujo:** 1) Locatario publica combo y franja horaria → 2) Visitante filtra por presupuesto (sin registrarse) y reclama cupón QR válido por 2 h → 3) Cajero escanea en `<= 1,5 s` (pantalla verde *Válido* o roja *Ya usado/Vencido*) → 4) Dashboard actualiza la tasa de conversión en vivo.
- **Guion:** *"El visitante navega sin barreras y solo deja nombre y correo con autorización Ley 1581 cuando reclama su descuento. El pago sigue siendo directo en su caja."*

### Diapositiva 5 · Solución Técnica, Seguridad y Cumplimiento Legal (3:45 – 4:45)
- **Contenido:** Diagrama de arquitectura (`B3-diagrama-arquitectura-despliegue-nuvora.png`): Nube **DigitalOcean** (`99,0 %` SLA), PostgreSQL 16 con bloqueo atómico contra doble uso (`SELECT FOR UPDATE`), `HTTPS/TLS 1.3`, `bcrypt`, 2 tabletas validadoras **Lenovo Tab (`FT-HW-01`)** y cumplimiento de **Ley 1581/2012, Ley 23/1982, Decisión 351/1993 y Ley 1273/2009**.

### Diapositiva 6 · ¿Por qué estos Proveedores? (Resumen del Comparativo B1) (4:45 – 5:45)
- **Contenido:** Comparamos 3 proveedores reales en nube y 3 en tabletas bajo las mismas fichas neutrales:
  - **Nube:** **DigitalOcean (`93,55 pts`)** ahorra **`$2.150.000`** en TCO a 36 meses frente a AWS Lightsail (`$8.520.000` vs. `$10.670.000`).
  - **Tabletas caja (×2):** **Lenovo Tab (`93,40 pts`)** ahorra **`$200.000`** en TCO a 36 meses frente a Samsung Tab A9 (`$1.900.000` vs. `$2.100.000`) con garantía directa en Colombia.

### Diapositiva 7 · Inversión Transparente y Ajuste al Presupuesto (5:45 – 7:00)
- **Cifras exactas de `B2` (coherentes con `G3-P1`):**
  - Subtotal (Software `$21.636.000` + Hardware `$3.900.000` + Nube/Soporte `$7.800.000`): **`$33.336.000`**
  - Reserva de contingencia (`7` riesgos cubiertos, `8,04 %`): **`$2.680.000`**
  - Margen comercial (`4,0 %` sobre precio): **`$1.500.667`** → Precio sin IVA: **`$37.516.667`**
  - IVA (`19 %`): **`$7.128.167`** → **TOTAL AÑO 1 CON IVA: `$44.644.833 COP`** *(debajo del tope de `$45.000.000`)*.
  - Operación Año 2 y Año 3: **`$11.165.175/año`** (Total 36 meses: `$66.975.183`).

### Diapositiva 8 · Cronograma, Hitos y Plan de Entrega (7:00 – 8:00)
- **Contenido:** `50 días hábiles` (`10 semanas`, `4 Sprints Scrum`) con equipo de `3` especialistas. Ruta crítica controlada (`T01→T02→T04→T06→T08→T10→T11→T12`) y pagos ligados a 4 hitos verificables (`30 % / 30 % / 25 % / 15 %`).

### Diapositiva 9 · Gestión de Riesgos, Garantías y ANS (8:00 – 9:00)
- **Contenido:** `7` riesgos con plan de mitigación y reserva financiera (`$2.680.000`); garantía de `6 meses` en software, `12 meses` en hardware, `8 h/mes` de soporte técnico y ANS medible (`99,0 %` disponibilidad, `<= 1,5 s` respuesta, `RPO 24 h`, `RTO 2 h`).

### Diapositiva 10 · Siguientes Pasos y Cierre (9:00 – 10:00)
- **Contenido:** 1) Revisión de sugerencias y firma del Acta de Validación (`B5`). 2) Incorporación de ajustes en la versión v1.1 (`B7`). 3) Firma de contrato e inicio del Sprint 1.

---

## 3. Objeciones Anticipadas de la Contraparte y Respuesta Preparada (4 Objeciones)

| # | Objeción probable del cliente | Respuesta técnica y comercial preparada |
| :---: | :--- | :--- |
| **1** | *"¿Qué pasa si se cae el servidor a mitad de un sábado lleno y perdemos los cupones redimidos de la mañana?"* | *"Hoy incluimos backups diarios (`RPO 24 h`), pero si para el centro comercial es crítico proteger las ventas del mismo día, podemos activar snapshots automáticos cada **12 horas** (`RPO 12 h`) por solo `$15.000/mes` adicionales (`$180.000/año`), manteniéndonos dentro del tope de `$45.000.000`."* |
| **2** | *"Queremos que el cliente también pueda pagar el almuerzo por PSE o tarjeta desde la app dentro del mismo presupuesto."* | *"Evaluamos esa opción en el análisis de alcance: incluir pasarela de pago implica tarifas bancarias por transacción, cuentas recaudadoras y cumplimiento de seguridad de pagos que aumentan el proyecto en más de `$9.500.000`, rompiendo el tope de `$45.000.000`. Mantener el cobro en caja acelera la salida en 10 semanas y elimina comisiones para los locatarios; podemos cotizarlo aparte como Fase 2."* |
| **3** | *"Muchos cajeros trabajan por turnos y no pueden asistir a una sola capacitación entre semana."* | *"Podemos ajustar el plan de capacitación de 1 jornada a **2 jornadas** (una entre semana y otra el sábado en la mañana) con un costo acotado de `$180.000` (4 horas adicionales) sin retrasar la fecha de entrega porque se ejecuta en paralelo."* |
| **4** | *"¿Qué pasa si un cliente intenta hacer trampa compartiendo el mismo código QR con un amigo para pedir dos descuentos?"* | *"Cada cupón tiene un código aleatorio criptográfico irrepetible y la base de datos PostgreSQL aplica un bloqueo atómico por fila (`SELECT FOR UPDATE`): el primer escaneo marca el cupón como `REDIMIDO` en milisegundos y cualquier segundo intento muestra inmediatamente pantalla roja indicando la fecha y hora exacta en que ya fue usado."* |
