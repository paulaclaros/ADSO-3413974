# A2. Fichas técnicas diligenciadas (4 fichas · Variante A)

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Variante aplicada:** **Variante A** (`60 usuarios totales`, `15 usuarios concurrentes en pico`, `1 sede`, `99,0 % de disponibilidad mensual`, `tope primer año $45.000.000 COP`).
- **Formato usado:** Las 4 fichas siguen exactamente los **14 campos** del formato propio definido en [`A1-formato-ficha-tecnica.md`](./A1-formato-ficha-tecnica.md). Ninguna ficha exige una marca comercial como requisito.

---

## Ficha 1 (`FT-SW-01`) — Software Propio: Plataforma Web/PWA Nuvora

| Campo | Especificación diligenciada |
| :--- | :--- |
| **1. Código de ficha** | `FT-SW-01` |
| **2. Nombre del componente** | Plataforma Web Responsiva (PWA) de Promociones, Filtro por Presupuesto y Cupones QR Dinámicos (*Nuvora*) |
| **3. Categoría** | Software propio (desarrollo a la medida — aplicación web cliente-servidor) |
| **4. Versión y fecha** | `v1.0` · `2026-12-01` |
| **5. Estándar base del formato** | `ISO/IEC 25010:2023` e `ISO/IEC/IEEE 29148:2018` |
| **6. Descripción y propósito** | Sistema web que conecta a los locales comerciales y plazoleta de comidas del Centro Comercial San Pedro Plaza con los visitantes, permitiendo filtrar menús por presupuesto, emitir cupones con código QR único de vigencia limitada (2 horas) y validarlos en caja con bloqueo contra doble redención. |
| **7. Cantidad y unidad de medida** | `1` plataforma web completa (6 módulos funcionales: Autenticación, Directorio/Filtro, Promociones, Cupones QR, Validador de Caja y Analítica) para `1 sede`. |

**8. Características técnicas medibles (7 parámetros verificables):**

| # | Parámetro técnico | Valor mínimo exigido | Unidad | Método de verificación |
| :---: | :--- | :---: | :---: | :--- |
| 1 | Tiempo de respuesta en validación y redención de cupón QR en caja (`RNF01`) | `<= 1,5` | segundos | Prueba de carga con 15 peticiones simultáneas sobre el endpoint de redención midiendo percentil 95 (`p95`). |
| 2 | Capacidad de usuarios concurrentes en hora pico (Variante A) | `>= 15` | usuarios simultáneos | Prueba de concurrencia simulando 15 sesiones activas (visitantes filtrando + cajeros redimiendo) con tasa de error `0 %`. |
| 3 | Capacidad de usuarios registrados en el piloto (Variante A) | `>= 60` | cuentas activas | Verificación en base de datos de cuentas creadas (1 administrador, 12 locatarios, 12 cajeros y 35+ visitantes). |
| 4 | Integridad contra doble redención de un mismo cupón (`RN-04`, `RNF04`) | `100` | % de bloqueo | Prueba automatizada enviando 2 solicitudes de redención paralelas con el mismo código QR; solo 1 responde exitoso y la segunda rechaza. |
| 5 | Factor de costo en derivación de contraseñas con hash y sal (`RNF02`) | `>= 10` | rondas (factor `2^10`) | Inspección del código de autenticación y verificación en la tabla `usuarios` de que no exista ninguna clave en texto plano. |
| 6 | Adaptabilidad móvil sin desborde horizontal (`RNF05`) | `360 a 1920` | píxeles de ancho | Prueba visual en herramientas de desarrollador de navegador verificando `0 px` de scroll horizontal y botones táctiles `>= 48x48 px`. |
| 7 | Tiempo de vigencia máxima (ventana de gracia) de un cupón emitido (`RN-02`) | `120` | minutos | Prueba funcional comparando la hora del servidor en la emisión y verificando el paso automático a estado `EXPIRADO` al minuto 121. |

| Campo | Especificación diligenciada |
| :--- | :--- |
| **9. Compatibilidad** | Navegadores web modernos compatibles con HTML5, CSS3 y WebRTC/cámara móvil (últimas 2 versiones estables de navegadores basados en Chromium, Gecko y WebKit) sobre Android 11+, iOS 15+, Windows 10/11 y Linux. |
| **10. Normas aplicables** | Ley 1581 de 2012 y Decreto 1074 de 2015 (protección de datos de visitantes), Ley 23 de 1982 y Decisión Andina 351 de 1993 (propiedad intelectual), Ley 1273 de 2009 (delitos informáticos), ISO/IEC 25010:2023 y WCAG 2.2 Nivel AA. |
| **11. Garantía y SLA** | Garantía de corrección de defectos de software por `6 meses` a partir del acta de entrega; soporte correctivo en horario comercial (8:00 a. m. a 8:00 p. m.) y disponibilidad objetivo `>= 99,0 %` mensual. |
| **12. Licenciamiento** | Licencia comercial propietaria a favor del proyecto/cliente con dependencias de código abierto permisivas (MIT y Apache-2.0) documentadas en `A4`. |
| **13. Entrega y aceptación** | Entrega en repositorio Git documentado + despliegue operativo en entorno de producción con acta de pruebas funcionales y de concurrencia aprobadas al 100 %. |
| **14. Observaciones** | No se incluyen pasarelas de pago en línea ni domicilios (excluidos del alcance MVP). Todas las especificaciones son neutrales respecto a marca de proveedor. |

---

## Ficha 2 (`FT-SW-02`) — Servicio de Infraestructura en la Nube (Alojamiento Web + BD Relacional)

| Campo | Especificación diligenciada |
| :--- | :--- |
| **1. Código de ficha** | `FT-SW-02` |
| **2. Nombre del componente** | Servicio de Alojamiento Web en la Nube (PaaS/VPS) con Base de Datos Relacional Administrada (DBaaS) y Certificado TLS |
| **3. Categoría** | Servicio en la nube (software como plataforma e infraestructura gestionada) |
| **4. Versión y fecha** | `v1.0` · `2026-12-01` |
| **5. Estándar base del formato** | `ISO/IEC 25010:2023` e `ISO/IEC/IEEE 29148:2018` |
| **6. Descripción y propósito** | Servicio contratado en modalidad de suscripción mensual para alojar el servidor de aplicación web/API de Nuvora, la base de datos relacional transaccional (11 tablas), las imágenes del directorio de locales y las copias de seguridad automáticas diarias. |
| **7. Cantidad y unidad de medida** | `1` entorno productivo (servidor de aplicación + instancia de base de datos relacional + dominio y DNS) contratado por `12` y proyectado a `36` meses. |

**8. Características técnicas medibles (7 parámetros verificables):**

| # | Parámetro técnico | Valor mínimo exigido | Unidad | Método de verificación |
| :---: | :--- | :---: | :---: | :--- |
| 1 | Disponibilidad mensual garantizada por contrato SLA (Variante A / `RNF06`) | `>= 99,0` | % mensual | Reporte mensual de monitor externo de disponibilidad (`uptime`) verificando caídas acumuladas `<= 7,2 horas/mes`. |
| 2 | Capacidad de cómputo asignada al servidor de aplicación | `>= 2` | vCPU | Inspección del panel de administración del proveedor de nube y comando `nproc` en el entorno desplegado. |
| 3 | Memoria RAM dedicada (aplicación + motor de base de datos) | `>= 4` | GB | Verificación en consola de métricas del proveedor y comando `free -m` en producción. |
| 4 | Almacenamiento sólido SSD inicial (BD + catálogo de imágenes + backups) | `>= 40` | GB SSD | Comprobación de volumen aprovisionado en consola del proveedor (cubre 36 meses de crecimiento calculado en `A5`). |
| 5 | Transferencia de datos mensual incluida (ancho de banda) | `>= 500` | GB / mes | Validación en la ficha comercial y panel de consumo de red del proveedor (cubre con holgura el tráfico pico de `A5`). |
| 6 | Cifrado obligatorio de tráfico en tránsito | `>= 1.3` | versión TLS (`HTTPS`) | Escaneo del dominio público con herramienta de verificación SSL/TLS confirmando calificación A y redirección automática de HTTP a HTTPS. |
| 7 | Frecuencia de respaldo automático (RPO) y retención mínima | `24` / `14` | horas (RPO) / días de retención | Verificación del historial de copias automáticas nocturnas y prueba trimestral de restauración en instancia de prueba (`RTO <= 2 h`). |

| Campo | Especificación diligenciada |
| :--- | :--- |
| **9. Compatibilidad** | Soporte nativo para entorno de ejecución JavaScript del lado del servidor (`Node.js 20/22 LTS`), motor SQL relacional ACID con bloqueos a nivel de fila (`SELECT FOR UPDATE`) y despliegue continuo vía Git. |
| **10. Normas aplicables** | Estándares de seguridad de centros de datos (`ISO/IEC 27001` o `SOC 2 Tipo II` del proveedor de nube) y cumplimiento de transferencia internacional de datos según Ley 1581 de 2012. |
| **11. Garantía y SLA** | SLA contractual mínimo de `99,0 %` mensual con soporte técnico por ticket `24/7` para incidentes de infraestructura y créditos de servicio ante incumplimiento. |
| **12. Licenciamiento** | Suscripción mensual/anual de servicio gestionado en la nube; incluye licencia del sistema operativo servidor Linux (GPLv2) y motor de base de datos relacional sin costo adicional por núcleo. |
| **13. Entrega y aceptación** | Entrega de credenciales administrativas en cuenta a nombre del proyecto/cliente, dominio apuntando por HTTPS y prueba exitosa de respaldo y restauración. |
| **14. Observaciones** | No se exige un proveedor de nube específico en esta ficha; en el Producto 2 (`B1`) se comparan 3 proveedores reales del mercado contra estos mismos 7 parámetros. |

---

## Ficha 3 (`FT-HW-01`) — Hardware de Punto de Venta: Terminal Móvil / Tableta Validadora de Caja

| Campo | Especificación diligenciada |
| :--- | :--- |
| **1. Código de ficha** | `FT-HW-01` |
| **2. Nombre del componente** | Tableta / Dispositivo Móvil de Validación de Cupones QR en Punto de Venta (Caja de Local Comercial) |
| **3. Categoría** | Hardware operativo para punto de venta |
| **4. Versión y fecha** | `v1.0` · `2026-12-01` |
| **5. Estándar base del formato** | `ISO/IEC 25010:2023` e `ISO/IEC/IEEE 29148:2018` |
| **6. Descripción y propósito** | Dispositivo portátil de mostrador destinado a los cajeros de los locales piloto de la plazoleta de comidas en San Pedro Plaza que no cuentan con lector QR propio, permitiendo escanear el cupón del visitante con la cámara trasera y ver la confirmación verde/roja en menos de 1,5 s. |
| **7. Cantidad y unidad de medida** | `2` unidades (tabletas piloto para validación en los dos locales ancla de la plazoleta de comidas en `1 sede`, Variante A; los demás locales operan desde su propio celular o PC de caja). |

**8. Características técnicas medibles (7 parámetros verificables):**

| # | Parámetro técnico | Valor mínimo exigido | Unidad | Método de verificación |
| :---: | :--- | :---: | :---: | :--- |
| 1 | Tamaño de pantalla táctil capacitiva con brillo apto para plazoleta | `>= 8,0` | pulgadas | Medición de diagonal en hoja técnica del fabricante y prueba de lectura visual bajo iluminación de local comercial. |
| 2 | Resolución de cámara trasera con autoenfoque (lectura de QR) | `>= 8` | megapíxeles (MP) | Prueba funcional escaneando 10 códigos QR desde pantallas de celulares a 15-30 cm en menos de 1,5 segundos. |
| 3 | Memoria RAM instalada para ejecución fluida del navegador | `>= 4` | GB | Inspección en ajustes del sistema operativo (`Acerca del dispositivo`) ejecutando el módulo validador sin cierres. |
| 4 | Almacenamiento interno flash | `>= 64` | GB | Inspección de almacenamiento disponible en configuración del sistema operativo. |
| 5 | Conectividad inalámbrica doble banda (Wi-Fi del centro comercial) | `>= 802.11ac (Wi-Fi 5)` | estándar IEEE 802.11 | Prueba de conexión a red inalámbrica de 5 GHz y validación de latencia `< 50 ms` hacia el servidor Nuvora. |
| 6 | Autonomía de batería en jornada comercial continua | `>= 5.000` | mAh (mín. `8 horas` de uso) | Revisión de especificación de batería y prueba de uso continuo en jornada de 8 horas sin carga intermedia. |
| 7 | Versión de sistema operativo móvil compatible con WebRTC / cámara web | `>= Android 12` (o equivalente con navegador actualizado) | versión de SO | Verificación en menú de sistema y acceso correcto a la API de cámara desde navegador web en HTTPS. |

| Campo | Especificación diligenciada |
| :--- | :--- |
| **9. Compatibilidad** | Totalmente compatible con la aplicación web/PWA Nuvora vía navegador moderno (sin necesidad de instalar aplicaciones nativas cerradas) y cargador eléctrico estándar 110 V / 60 Hz de Colombia. |
| **10. Normas aplicables** | Certificación de seguridad eléctrica para cargador (`RETIE` / normativa colombiana vigente), certificación de radiofrecuencia FCC/CRC y garantía legal al consumidor (Ley 1480 de 2011). |
| **11. Garantía y SLA** | Garantía directa de fabricante o distribuidor autorizado en Colombia mínima de `12 meses` por defectos de fábrica, con tiempo de respuesta de garantía `<= 15 días hábiles`. |
| **12. Licenciamiento** | Sistema operativo móvil preinstalado con licencia OEM legal incluida en el equipo. |
| **13. Entrega y aceptación** | Equipos nuevos en empaque sellado con factura electrónica legal, cargador, funda protectora de mostrador y prueba de escaneo de cupón QR real en vivo antes de firmar acta de recibo. |
| **14. Observaciones** | No se exige marca ni modelo comercial; cualquier equipo que cumpla o supere los 7 valores medibles de la tabla es elegible para el comparativo de proveedores (`B1`). |

---

## Ficha 4 (`FT-HW-02`) — Hardware de Desarrollo y Pruebas: Estación de Trabajo del Equipo

| Campo | Especificación diligenciada |
| :--- | :--- |
| **1. Código de ficha** | `FT-HW-02` |
| **2. Nombre del componente** | Computador Portátil de Desarrollo, Pruebas y Soporte Técnico para el Equipo Nuvora |
| **3. Categoría** | Hardware / Infraestructura de desarrollo y soporte |
| **4. Versión y fecha** | `v1.0` · `2026-12-01` |
| **5. Estándar base del formato** | `ISO/IEC 25010:2023` e `ISO/IEC/IEEE 29148:2018` |
| **6. Descripción y propósito** | Estación de trabajo requerida para programar, compilar y ejecutar pruebas locales de backend, frontend y base de datos PostgreSQL de la plataforma Nuvora, así como brindar soporte técnico en el centro comercial. |
| **7. Cantidad y unidad de medida** | `1` unidad nueva adquirida para soporte/pruebas del proyecto *(los otros 2 equipos del equipo de 3 desarrolladores se aportan como recursos propios existentes sin costo de adquisición, declarado en supuestos de `A6`)*. |

**8. Características técnicas medibles (7 parámetros verificables):**

| # | Parámetro técnico | Valor mínimo exigido | Unidad | Método de verificación |
| :---: | :--- | :---: | :---: | :--- |
| 1 | Procesador de 64 bits con soporte de virtualización | `>= 6` núcleos / `>= 2,0` GHz base | núcleos / GHz | Verificación en información del sistema (`lscpu` / Administrador de tareas) y virtualización habilitada en BIOS. |
| 2 | Memoria RAM física para ejecutar editor, navegador y BD local | `>= 16` | GB DDR4/DDR5 | Verificación de memoria instalada corriendo en paralelo servidor local, base de datos relacional y pruebas E2E. |
| 3 | Unidad de almacenamiento de estado sólido NVMe | `>= 512` | GB SSD NVMe | Comprobación de capacidad y velocidad secuencial de lectura `>= 1.500 MB/s`. |
| 4 | Resolución de pantalla integrada para diseño UX/UI y código | `>= 1920 x 1080` (Full HD, `>= 14"`) | píxeles / pulgadas | Verificación en configuración de pantalla del sistema operativo. |
| 5 | Conectividad de red inalámbrica y puertos de datos | `Wi-Fi 6 (802.11ax)` + `>= 2` USB + `1` HDMI | estándar / cantidad puertos | Prueba de conexión inalámbrica estable y salida a monitor externo / proyector de demostración. |
| 6 | Autonomía de batería para jornadas de pruebas en sitio | `>= 6` | horas | Especificación del fabricante (`>= 45 Wh`) y prueba de trabajo continuo en sitio en San Pedro Plaza. |
| 7 | Peso máximo para portabilidad en visitas a locales | `<= 1,9` | kilogramos (kg) | Verificación en ficha técnica del fabricante antes de la compra. |

| Campo | Especificación diligenciada |
| :--- | :--- |
| **9. Compatibilidad** | Compatible con sistemas operativos de 64 bits (Linux Ubuntu LTS o Windows 11 Pro), Node.js 22 LTS, PostgreSQL 16 y navegadores de prueba. |
| **10. Normas aplicables** | Certificación de eficiencia energética (`Energy Star` o equivalente), cargador 110 V / 60 Hz certificado (`RETIE`) y garantía legal colombiana (Ley 1480 de 2011). |
| **11. Garantía y SLA** | Garantía mínima de `12 meses` en centro de servicio autorizado en Colombia con factura electrónica. |
| **12. Licenciamiento** | Sistema operativo con licencia OEM original preinstalada o distribución Linux libre (Ubuntu LTS), más herramientas de desarrollo gratuitas (VS Code / Git). |
| **13. Entrega y aceptación** | Entrega de equipo nuevo sellado con factura electrónica y verificación de encendido, arranque del entorno de desarrollo local y ejecución sin errores de la suite de pruebas de Nuvora. |
| **14. Observaciones** | No se exige marca ni modelo comercial; en `B1` se comparan 3 equipos reales del mercado colombiano que cumplan o superen estas 7 características. |
