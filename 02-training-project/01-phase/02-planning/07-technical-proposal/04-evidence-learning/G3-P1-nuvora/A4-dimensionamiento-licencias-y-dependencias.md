# A4. Dimensionamiento de licencias e inventario de dependencias

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Parámetros base de la Variante A:** `60 usuarios totales`, `15 concurrentes en pico`, `1 sede`, `99,0 % disponibilidad`, equipo de `3 desarrolladores`, `TRM = $4.000 COP/USD`.

---

## 1. Dimensionamiento de licencias de software y servicios (7 componentes)

Cada cantidad se calcula explícitamente a partir de los parámetros de la **Variante A** y el tamaño del equipo (3 desarrolladores) + 1 sede piloto:

| # | Componente | Tipo de licencia | Modelo de cobro | Fórmula de cantidad (desde Variante A) | Cantidad | Costo unitario y periodo | Costo 12 meses (COP, sin IVA) | Costo 36 meses (COP, sin IVA) | Obligaciones de cumplimiento |
| :---: | :--- | :--- | :--- | :--- | :---: | :--- | ---: | ---: | :--- |
| **1** | **Sistema Operativo de Servidor (Linux Ubuntu Server LTS)** | Open Source (GPLv2 / licencias libres) | Gratuita (incluida en la instancia de nube) | `= 1 instancia por sede (1 sede)` | `1` instancia | `$0` (incluida en servidor) | `$0` | `$0` | Mantener avisos de licencia de paquetes del kernel; aplicar parches de seguridad LTS; no se redistribuye el SO modificado. |
| **2** | **Motor de Base de Datos Relacional (PostgreSQL 16 administrado)** | Open Source permisiva (*PostgreSQL License*) + servicio gestionado | Suscripción mensual por instancia (2 vCPU / 4 GB RAM / 40 GB SSD) | `= 1 instancia BD para 1 sede y <= 60 usuarios (15 pico)` | `1` instancia | `$15 USD/mes` (`$60.000 COP/mes`) | `$720.000` | `$2.160.000` | La licencia PostgreSQL permite uso comercial gratuito sin *copyleft*; solo conservar aviso de copyright y pagar la suscripción mensual del hosting administrado. |
| **3** | **Entorno de Ejecución y Framework Web (Node.js 22 LTS + Next.js/React)** | Open Source permisiva (**MIT**) | Gratuita (sin cobro por usuario ni por núcleo) | `= 1 servidor producción + 3 estaciones dev` | `4` entornos | `$0` (perpetua libre) | `$0` | `$0` | Incluir texto de la licencia MIT y aviso de copyright en el archivo `THIRD-PARTY-LICENSES.txt` del proyecto; sin obligación de abrir el código de Nuvora. |
| **4** | **Hosting de Aplicación Web/API + Dominio `.co` y SSL TLS 1.3** | Servicio comercial en nube (PaaS/VPS) + Let's Encrypt SSL | Suscripción mensual (cómputo) + anual (dominio `.co`) | `= 1 entorno productivo (1 sede, 99,0 % SLA) + 1 dominio` | `1` servidor + `1` dominio | Hosting `$20 USD/mes` (`$80.000/mes`) + Dominio `$120.000/año` | `$1.080.000` | `$3.240.000` | Cumplir términos de uso aceptable del proveedor cloud y renovar automáticamente el certificado TLS cada 90 días y el dominio anualmente. |
| **5** | **Herramientas de Desarrollo (VS Code) y Diseño UI/UX (Figma Professional)** | VS Code: MIT (gratuita) · Figma: Comercial SaaS | VS Code: gratuita · Figma: **nominal por editor** | `= 3 dev (VS Code) · = 1 editor UX/UI (Figma)` | `3` VS Code + `1` asiento Figma | VS Code `$0` · Figma `$15 USD/mes` (`$60.000/mes` durante 6 meses de diseño/ajustes Año 1 y 3 meses/año en años 2-3) | `$360.000` | `$720.000` | Respetar modelo nominal (cuenta individual intransferible por diseñadora UX/UI); no compartir credenciales de una licencia paga entre varios editores. |
| **6** | **Control de Versiones y CI/CD (GitHub Free / Team)** | SaaS comercial con plan gratuito para equipos pequeños | Suscripción gratuita hasta 2.000 min/mes de Actions | `= 3 cuentas nominales (equipo de 3 desarrolladores)` | `3` usuarios | `$0` (plan Free con repositorios privados/públicos) | `$0` | `$0` | Cumplir límites de minutos de CI/CD (2.000 min/mes) y no almacenar secretos, llaves privadas ni datos personales reales en repositorios públicos. |
| **7** | **Servicio de Correo Transaccional SMTP (para recuperación de clave `RF03`)** | SaaS comercial con nivel de entrada | Suscripción mensual por volumen de correos (`<= 10.000 correos/mes`) | `= 60 usuarios × ~5 correos/mes = 300 correos/mes (cubre capa gratuita/básica)` | `1` suscripción básica | `$0` en capa base hasta 3.000 correos/mes (`$20.000/mes` plan pago reservado desde mes 1 para garantía de entregabilidad) | `$240.000` | `$720.000` | Configurar registros DNS `SPF`, `DKIM` y `DMARC` en el dominio para evitar bloqueo antispam y cumplir Ley 1581 (no enviar publicidad sin permiso). |

- **Total licencias y suscripciones nube/servicios (sin IVA):**
  - **12 meses (Año 1):** `$2.400.000 COP` *(las cifras exactas con fórmulas viven en la hoja `Licencias_Infra_Op` de [`A6-estimacion-economica-nuvora.xlsx`](./A6-estimacion-economica-nuvora.xlsx))*.
  - **36 meses (3 años):** `$6.840.000 COP`.
- *Nota sobre sistemas operativos de hardware adquirido (`FT-HW-01` y `FT-HW-02`):* Las 2 tabletas de punto de venta y el computador portátil nuevo traen licencia OEM preinstalada incluida en el precio del equipo (no requieren compra de licencia separada).

---

## 2. Inventario de dependencias del código fuente de Nuvora (7 librerías clave)

Basado en la arquitectura y dependencias técnicas definidas en `SRS_Nuvora_SanPedroPlaza.md` (Secciones 8, 9 y 12) y el prototipo de `mercago-sanpedroplaza/`:

| # | Dependencia / Paquete | Uso dentro de Nuvora | Versión ref. | Licencia | ¿Tiene efecto viral (Copyleft)? | Alerta y análisis de compatibilidad |
| :---: | :--- | :--- | :---: | :---: | :---: | :--- |
| **1** | **`react` / `react-dom`** | Construcción de la interfaz interactiva del visitante, filtro por presupuesto y billetera de cupones. | `18.3.x` | **MIT** | No (permisiva) | ✅ **Compatible:** Permite uso comercial y cerrado conservando el aviso de copyright. |
| **2** | **`next`** (Next.js) | Framework full-stack web responsivo, enrutamiento y API REST. | `14.2.x` | **MIT** | No (permisiva) | ✅ **Compatible:** Permite uso comercial y despliegue propio sin pagar regalías. |
| **3** | **`prisma` / `@prisma/client`** | ORM tipado y migraciones sobre PostgreSQL con transacciones atómicas (`RNF04`). | `5.20.x` | **Apache-2.0** | No (permisiva) | ✅ **Compatible:** Exige incluir el archivo `LICENSE` y `NOTICE` de Apache-2.0 y declarar si se modifica la librería; concede licencia expresa de patentes. |
| **4** | **`bcryptjs`** | Derivación de contraseñas con hash y sal ajustable (`RNF02`, factor >= 10). | `2.4.x` | **MIT** | No (permisiva) | ✅ **Compatible:** Libre para software comercial; sin dependencias nativas C++. |
| **5** | **`jsonwebtoken`** | Emisión y verificación de tokens JWT por rol (`RF02`: Visitante, Locatario, Cajero, Admin). | `9.0.x` | **MIT** | No (permisiva) | ✅ **Compatible:** Permite uso comercial conservando atribución MIT. |
| **6** | **`qrcode`** | Renderizado dinámico del código QR del cupón en el celular del visitante (`RF14`). | `1.5.x` | **MIT** | No (permisiva) | ✅ **Compatible:** Libre para uso comercial en frontend y backend. |
| **7** | **`tailwindcss`** | Sistema de estilos *mobile-first* responsivo (`RNF05`, botones táctiles >= 48x48 px). | `3.4.x` | **MIT** | No (permisiva) | ✅ **Compatible:** No impone restricciones sobre el código propietario de Nuvora. |

> **Verificación de riesgo de licenciamiento:** Ninguna dependencia de Nuvora usa licencias *copyleft* fuerte (`GPLv3` o `AGPLv3`), por lo que **no existe conflicto legal** para comercializar o licenciar Nuvora como software propietario ni costo de reemplazo de librerías (`$0 COP`).

---

## 3. Decisión y justificación de la licencia de nuestro propio software (**Nuvora**)

### Licencia elegida para Nuvora: **Licencia Comercial Propietaria (Derechos Reservados con Licencia de Uso al Cliente)**

**Justificación técnica y de negocio:**
1. **Protección del modelo comercial en centros comerciales:** Nuvora está diseñado como producto replicable para el Centro Comercial San Pedro Plaza y, a futuro, para otros centros comerciales del Huila y Colombia. Si lo publicáramos bajo licencia **GPLv3**, cualquier tercero o competidor podría tomar el código fuente, montarlo y redistribuirlo libremente; y si usáramos **MIT**, cualquiera podría revender nuestra plataforma sin pagarnos.
2. **Compatibilidad total con las dependencias:** Como demostramos en la Sección 2, el 100 % de las librerías usadas en Nuvora son **MIT** y **Apache-2.0**, las cuales autorizan explícitamente su integración dentro de un producto de código propietario siempre que incluyamos los avisos de copyright y el texto `NOTICE` en el archivo `THIRD-PARTY-LICENSES.txt`.
3. **Respaldo legal en Colombia (Ley 23 de 1982 y Decisión Andina 351 de 1993):** El equipo conserva los **derechos morales** de autoría (inalienables) y otorga al cliente (San Pedro Plaza) una **licencia de uso no exclusiva para 1 sede** (o cesión pactada por escrito en el contrato según se acuerde), acompañada del registro gratuito de soporte lógico ante la Dirección Nacional de Derecho de Autor (**DNDA**).
