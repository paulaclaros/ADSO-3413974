# G3 · Propuesta técnica · README de entrega (Producto 1)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P1 Especificaciones técnicas |
| Usuario de GitHub del autor | `@paulaclaros` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **A** *(60 usuarios totales, 15 concurrentes, 1 sede, 99,0 % disponibilidad, tope $45.000.000 — elegida por coincidir con 1 sede de San Pedro Plaza y 99,0 % de RNF06 del SRS; parametrizada en Excel para ajuste inmediato)* |
| Caso de estudio (nombre del proyecto de mi fork) | **Nuvora** — Ecosistema Digital de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza) |
| Fecha de la última actualización | `2026-12-05` |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| Base de requisitos funcionales, no funcionales y reglas del proyecto | `03-execute/09-week/02-optional-activity/Levantamiento_Requisitos.docx` y SRS v2.0 del proyecto formativo **Nuvora** (evolución del marketplace de la semana 14 `03-execute/14-week/02-optional-activity/Impulso_Shop_Digital_Marketplace.pptx` y repositorio `paulaclaros/mercago-sanpedroplaza`) | Tomé los 20 requisitos funcionales (`RF01`-`RF20`), 10 no funcionales (`RNF01`-`RNF10`) y 7 reglas de negocio (`RN-01`-`RN-07`) de Nuvora para redactar las 4 fichas técnicas medibles (`A2`) y los 7 parámetros de capacidad (`A5`). |
| Planificación Scrum y módulos de trabajo del equipo de 3 integrantes | `03-execute/10-week/02-optional-activity/Cronograma weeks.md` y tablero de Sprints del proyecto Nuvora | Reutilicé la división en 6 módulos y 4 Sprints del equipo de 3 desarrolladores para estructurar los 10 ítems de esfuerzo del cálculo Bottom-Up (`A6`). |
| Estructura técnica de dependencias y arquitectura base | `03-execute/12-week/01-session/design-software/docs/00-discovery/estructura-tecnica-inicial.md` (como referencia estructural) y código frontend de `mercago-sanpedroplaza` | Levanté el inventario real de las 7 librerías de Nuvora (`react`, `next`, `prisma`, `bcryptjs`, `jsonwebtoken`, `qrcode`, `tailwindcss`) y verifiqué la compatibilidad de sus licencias en `A4`. |

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| **A1. Formato de ficha técnica** | Construí desde cero un formato propio de **14 campos** basado en `ISO/IEC 25010:2023` e `ISO/IEC/IEEE 29148`, con subtabla obligatoria de valor, unidad y método de verificación y regla de neutralidad de marcas. | Cumplir al 100 % el Criterio `C1` de `Rubricas_G3.md` y estandarizar las 4 fichas del proyecto. |
| **A2. Fichas técnicas diligenciadas (4 fichas)** | Convertí los requisitos generales de Nuvora en **4 fichas técnicas neutrales** (`FT-SW-01` Software Nuvora, `FT-SW-02` Nube/BD, `FT-HW-01` Tableta validadora de caja, `FT-HW-02` Portátil de soporte), cada una con **7 características medibles** adaptadas a la Variante A. | Eliminar adjetivos vagos y marcas obligatorias, cumpliendo el Criterio `C2`. |
| **A3. Referente técnico con normatividad vigente** | Construí desde cero la tabla de **5 referentes legales y técnicos** (Ley 1581 de 2012 + Decreto 1074 de 2015, Ley 23 de 1982, Decisión Andina 351 de 1993, ISO/IEC 25010:2023 y Ley 1273 de 2009) con enlaces oficiales verificados el `2026-12-01`, separándolos expresamente de las reglas internas `RN-01` a `RN-07`. | Cumplir el Criterio `C3` sin mezclar normas internas del proyecto con leyes nacionales. |
| **A4. Dimensionamiento de licencias e inventario** | Construí la tabla de **7 componentes** con fórmulas de cantidad desde la Variante A, el inventario de **7 dependencias** reales de Nuvora y la decisión justificada de **Licencia Comercial Propietaria** con registro DNDA. | Cumplir el Criterio `C4` garantizando cero conflictos *copyleft* y respaldo de propiedad intelectual. |
| **A5. Condiciones técnicas** | Calculé con fórmulas y supuestos explícitos **7 parámetros de capacidad** (60 usuarios / 15 concurrentes, almacenamiento 12 y 36 meses, ancho de banda `6 Mbps` / `27 GB/mes`, disponibilidad `99,0 %`, latencia `<= 1,5 s`, `RPO 24 h` / `RTO 2 h`). | Cumplir el Criterio `C5` asegurando coherencia numérica con `A2` y la Variante A. |
| **A6. Condiciones económicas (Excel con fórmulas)** | Creé el libro [`A6-estimacion-economica-nuvora.xlsx`](./A6-estimacion-economica-nuvora.xlsx) con **4 pestañas y fórmulas vivas** (10 ítems de esfuerzo Bottom-Up, proyección 12 y 36 meses, clasificación directos/indirectos y únicos/recurrentes, contingencia 8 %, IVA 19 % al final y rango de error `-15 % / +25 %`), respetando el tope de `$45.000.000` (`$42.843.427` Año 1). | Cumplir el Criterio `C6` y todas las convenciones del Anexo D. |

## 4. Enlaces a los entregables

### Solo Producto 1

- [x] A1. Formato de ficha técnica: [`A1-formato-ficha-tecnica.md`](./A1-formato-ficha-tecnica.md)
- [x] A2. Fichas técnicas diligenciadas (4 o más): [`A2-fichas-tecnicas-diligenciadas.md`](./A2-fichas-tecnicas-diligenciadas.md)
- [x] A3. Referente técnico (4 referentes obligatorios con fecha y enlace de verificación; un quinto opcional): [`A3-referente-tecnico-normatividad.md`](./A3-referente-tecnico-normatividad.md)
- [x] A4. Dimensionamiento de licencias e inventario de dependencias: [`A4-dimensionamiento-licencias-y-dependencias.md`](./A4-dimensionamiento-licencias-y-dependencias.md)
- [x] A5. Estimación de condiciones técnicas (5 o más parámetros): [`A5-estimacion-condiciones-tecnicas.md`](./A5-estimacion-condiciones-tecnicas.md)
- [x] A6. Estimación preliminar de condiciones económicas (hoja de cálculo con fórmulas): [`A6-estimacion-economica-nuvora.xlsx`](./A6-estimacion-economica-nuvora.xlsx) y resumen [`A6-estimacion-economica.md`](./A6-estimacion-economica.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P1] Fichas diligenciadas / características medibles por ficha | `4` fichas / `7` características medibles por ficha |
| [P1] Referentes técnicos (4 o más) / incluyen Ley 1581 de 2012, Ley 23 de 1982, Decisión Andina 351 y un estándar | `5` referentes / `sí` (incluye las 4 obligatorias + Ley 1273 de 2009) |
| [P1] Componentes de licencias / dependencias inventariadas | `7` componentes / `7` dependencias de código |
| Mis hojas de cálculo usan fórmulas | `sí` (100 % de totales, conversiones TRM, `SUMIF`, contingencia, IVA y rango de error con fórmulas vivas) |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| `2026-12-01` | Elaboración de formato de ficha (`A1`), 4 fichas técnicas de Nuvora (`A2`), referente legal (`A3`), dimensionamiento de licencias (`A4`), condiciones técnicas (`A5`) y Excel económico preliminar (`A6`). | `c069132`, `ea24ed9` |
| `2026-12-02` | Actualización cruzada del parámetro `RPO` y capacidad de almacenamiento en `A5` frente a la validación v1.1 de `G3-P2` y verificación final del `README.md`. | `37c1582` |
| `2026-12-05` | Verificación final pre-entrega del Anexo C (mínimos, fórmulas vivas del Excel `A6`, enlaces y vigencia de fuentes legales antes de las 6:00 a. m.). | Commit de cierre (`2026-12-05`) |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| Secretaría del Senado — Ley 1581 de 2012 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_1581_2012.html`) | `2026-12-01` | Verificar vigencia y obligaciones de protección de datos personales en `A3`. |
| SUIN-Juriscol — Decreto 1074 de 2015 (`https://www.suin-juriscol.gov.co/viewDocument.asp?id=30019935`) | `2026-12-01` | Verificar reglamentación vigente de la Ley 1581 en `A3`. |
| Secretaría del Senado — Ley 23 de 1982 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_0023_1982.html`) | `2026-12-01` | Verificar marco de derechos de autor patrimoniales y morales en `A3` y `A4`. |
| DNDA — Normativa y Decisión Andina 351 de 1993 (`https://www.derechodeautor.gov.co/es/normativa`) | `2026-12-01` | Verificar régimen de protección de software y bases de datos en `A3` y `A4`. |
| Secretaría del Senado — Ley 1273 de 2009 (`https://www.secretariasenado.gov.co/senado/basedoc/ley_1273_2009.html`) | `2026-12-01` | Verificar tipificación de delitos informáticos aplicable a auditoría y cupones QR en `A3`. |
| ISO — ISO/IEC 25010:2023 (`https://www.iso.org/standard/78176.html`) | `2026-12-01` | Base estándar para el formato de ficha técnica (`A1`) y métricas de calidad (`A2`, `A3`). |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Asistente de IA | Apoyo en la redacción organizada de las tablas Markdown de `A1` a `A5` y generación del script que construyó el archivo Excel con fórmulas de `A6`. | `A1`, `A2`, `A3`, `A4`, `A5` y `A6` | Verifiqué todas las cifras con los requisitos reales del SRS de Nuvora (`SRS_Nuvora_SanPedroPlaza.md`), comprobé en fuentes oficiales las 4 leyes colombianas y validé que cada fórmula del Excel (`SUM`, `SUMIF`, TRM, contingencia e IVA 19 %) diera exactamente dentro del tope de `$45.000.000`. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: El SRS base del proyecto **Nuvora** (San Pedro Plaza) se formuló en el equipo de 3 aprendices (roles Backend/DBA, Frontend Locatario/Cajero y UX/UI Frontend); todas las fichas técnicas, referentes, cálculos de licencias y hoja económica de esta entrega son de elaboración individual de `@paulaclaros`.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@paulaclaros` · Fecha: `2026-12-05`

## 10. Lista de chequeo final pre-entrega (Anexo C de `Rubricas_G3.md`)

- [x] Carpeta `G3-P1-nuvora/` ubicada en `02-training-project/01-phase/02-planning/07-technical-proposal/04-evidence-learning/`.
- [x] `README.md` diligenciado con la plantilla oficial y sin datos personales reales.
- [x] Mínimos verificados: 1 formato de 14 campos (`A1`), 4 fichas con 7 características medibles sin marca (`A2`), 5 referentes legales/técnicos oficiales (`A3`), 7 componentes y 7 dependencias (`A4`), 7 parámetros técnicos (`A5`) y Excel con 85 fórmulas vivas (`A6`).
- [x] Commits propios repartidos en 3 días distintos (`2026-12-01`, `2026-12-02` y `2026-12-05`) antes de las 6:00 a. m. del sábado 5 de diciembre.
