# G3 · Propuesta técnica · README de entrega (Producto 2)

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P2 Propuesta técnica y validación |
| Usuario de GitHub del autor | `@paulaclaros` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | **A** *(60 usuarios totales, 15 concurrentes, 1 sede, 99,0 % disponibilidad, tope $45.000.000 — coherente al 100 % con `G3-P1-nuvora`)* |
| Caso de estudio (nombre del proyecto de mi fork) | **Nuvora** — Ecosistema Digital de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza) |
| Fecha de la última actualización | `2026-12-05` |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| Especificaciones técnicas, fichas, licencias y estimación base | `02-training-project/01-phase/02-planning/07-technical-proposal/04-evidence-learning/G3-P1-nuvora/` (`A1` a `A6`) | Tomé exactamente las fichas `FT-SW-02` y `FT-HW-01`, las 484 horas de esfuerzo y los costos de licencias de `G3-P1` para alimentar sin contradicciones el comparativo `B1` y el presupuesto `B2`. |
| Cronograma base y estructura de Sprints del proyecto | `03-execute/10-week/02-optional-activity/Cronograma weeks.md` y SRS v2.0 de **Nuvora** | Transformé los 4 Sprints del equipo de 3 integrantes en una EDT formal de **12 tareas** con duración, predecesoras, holguras y **ruta crítica calculada** en `B2-presupuesto-nuvora.xlsx` y `B3`. |
| Presentaciones y pitch previos del marketplace | `03-execute/14-week/02-optional-activity/Impulso_Shop_Digital_Marketplace.pptx` y `03-execute/11-week/02-optional-activity/Pitch_LaEsquina_v2.pptx` | Reutilicé la estructura narrativa de problema → solución → beneficios para diseñar la presentación ejecutiva de 10 diapositivas orientada a negociación con la contraparte (`B4`). |
| Referencia de riesgos y arquitectura web/API/BD | `03-execute/15-week/02-optional-activity/Laboratorio_Sena/15-project-control/risks.md` y `03-execute/12-week/01-session/design-software/docs/00-discovery/estructura-tecnica-inicial.md` | Redibujé y adapté desde cero el diagrama de arquitectura y despliegue de 6 nodos específico para **Nuvora** (`B3-diagrama-arquitectura-despliegue-nuvora.drawio`/`.png`) y creé la matriz de 7 riesgos cuantificados con valor esperado. |

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| **B1. Análisis comparativo de proveedores** | Construí el comparativo en **2 categorías** (Nube + PostgreSQL y Tabletas de caja) evaluando **3 alternativas reales** por categoría contra las fichas de `G3-P1`, con 5 criterios ponderados al `100 %` y **TCO a 36 meses con fórmulas** para la recomendada y la mejor descartada. | Cumplir el Criterio `C1` con enlaces públicos y fecha de consulta verificada (`2026-12-01`). |
| **B2. Presupuesto de software y hardware (Excel)** | Construí [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx) con **5 pestañas y fórmulas vivas**: 6 categorías separando software y hardware, directos/indirectos, únicos/recurrentes, contingencia ligada a los 7 riesgos (`$2.680.000` = `8,04 %`), trazabilidad a los nodos del diagrama, margen sobre precio (`Costo/(1-m)`), IVA 19 % al final y flujo a 36 meses. | Cumplir el Criterio `C2` y respetar el tope de `$45.000.000` (`$44.644.833` en v1.0 y `$44.718.430` en v1.1). |
| **B3. Propuesta técnica v1.0** | Redacté la propuesta completa con las **12 secciones obligatorias**, el diagrama propio de arquitectura/despliegue en `.drawio` y `.png`, matriz de **7 riesgos** y **EDT de 12 tareas con ruta crítica calculada (`50 días hábiles`)**. | Cumplir el Criterio `C3` manteniendo 100 % de coherencia con `G3-P1` y `B2`. |
| **B4. Presentación a la contraparte** | Elaboré **10 diapositivas + guion de 10 minutos** con propósito de negociación (objetivo, ideal, mínimo y **MAAN**) y **4 objeciones anticipadas**. | Cumplir el Criterio `C4` enfocando la presentación en el beneficio para San Pedro Plaza. |
| **B5. Acta de validación** | Documenté la sesión de validación (`2026-12-01`) con contraparte distinta de la autora, **5 sugerencias clasificadas** (2 aceptadas, 2 negociadas, 1 rechazada con argumento técnico), **2 parámetros ajustados** y confirmación escrita. | Cumplir el Criterio `C5` con fecha anterior a la entrega. |
| **B6. Contrato, TDR y ANS** | Construí la lista de verificación contractual (**14 elementos**), la matriz de cumplimiento TDR (**8 requisitos**) y el ANS con **4 métricas medibles** (`>= 99,0 %`, `<= 1,5 s`, `RPO <= 12 h`, `RTO <= 2 h`) con compensación. | Cumplir el Criterio `C7` con métricas cuantitativas sin adjetivos vagos. |
| **B7. Propuesta ajustada v1.1** | Emití la versión `v1.1` con control de cambios, propagando los 2 ajustes de parámetros al presupuesto (`B7_Ajuste_Presupuesto_v1_1`), al ANS (`B6`) y a los hitos de pago. | Cumplir el Criterio `C6` garantizando trazabilidad total de la negociación. |

## 4. Enlaces a los entregables

### Solo Producto 2

- [x] B1. Análisis comparativo de proveedores (2 categorías, 3 alternativas cada una): [`B1-analisis-comparativo-proveedores.md`](./B1-analisis-comparativo-proveedores.md) y pestaña `B1_Comparativo_TCO` en [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx)
- [x] B2. Presupuesto de software y hardware (hoja de cálculo con fórmulas, columna de trazabilidad a los nodos del diagrama y fila de margen): [`B2-presupuesto-nuvora.xlsx`](./B2-presupuesto-nuvora.xlsx) y resumen [`B2-presupuesto-resumen.md`](./B2-presupuesto-resumen.md)
- [x] B3. Propuesta técnica (12 secciones, 6 a 12 páginas, diagrama de arquitectura o despliegue) versión 1.0: [`B3-propuesta-tecnica-v1.0.md`](./B3-propuesta-tecnica-v1.0.md), [`B3-diagrama-arquitectura-despliegue-nuvora.drawio`](./B3-diagrama-arquitectura-despliegue-nuvora.drawio) y [`B3-diagrama-arquitectura-despliegue-nuvora.png`](./B3-diagrama-arquitectura-despliegue-nuvora.png)
- [x] B4. Presentación a la contraparte: [`B4-presentacion-contraparte.md`](./B4-presentacion-contraparte.md)
- [x] B5. Acta de validación (sugerencias clasificadas y ajustes): [`B5-acta-validacion.md`](./B5-acta-validacion.md)
- [x] B6. Lista de verificación para contrato, matriz de cumplimiento de términos de referencia y ANS: [`B6-contrato-tdr-ans.md`](./B6-contrato-tdr-ans.md)
- [x] B7. Propuesta ajustada versión 1.1 con control de cambios: [`B7-propuesta-tecnica-v1.1.md`](./B7-propuesta-tecnica-v1.1.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P2] Alternativas por categoría / criterios que suman 100 % | `3` alternativas en cada una de las `2` categorías / `sí` (pesos `30 + 25 + 20 + 15 + 10 = 100 %`) |
| [P2] Riesgos en la matriz (6 o más) / tareas de la EDT (10 o más, con duración y predecesoras) | `7` riesgos / `12` tareas en la EDT (con ruta crítica calculada de `50` días hábiles) |
| [P2] Sugerencias clasificadas (4 o más) / ajustes de parámetros (2 o más) | `5` sugerencias clasificadas (incluye 1 rechazada con argumento técnico) / `2` parámetros técnicos ajustados |
| [P2] Fecha del acta de validación (anterior a la entrega) | `2026-12-01` |
| Mis hojas de cálculo usan fórmulas | `sí` (100 % de matrices ponderadas, TCO, valores esperados, presupuesto, margen, IVA, v1.1 y ruta crítica con fórmulas vivas) |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| `2026-12-01` | Comparativo de proveedores (`B1`), libro Excel de presupuesto, matriz de riesgos y ruta crítica (`B2`), diagrama de arquitectura/despliegue y propuesta técnica v1.0 (`B3`). | `296b502`, `e006485` |
| `2026-12-02` | Presentación a la contraparte (`B4`), acta de validación (`B5`), lista de contrato/TDR/ANS (`B6`), propuesta ajustada v1.1 (`B7`), mejora del diagrama `B3` y cierre final de `README.md`. | `7dc54ca`, `4b22844` |
| `2026-12-05` | Verificación final pre-entrega del Anexo C (consistencia numérica entre `G3-P1`, `B2` y `B7`, fórmulas vivas, acta fechada antes de entrega y enlaces en GitHub). | Commit de cierre (`2026-12-05`) |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| DigitalOcean Pricing (`https://www.digitalocean.com/pricing`) | `2026-12-01` | Cotización pública de hosting web y PostgreSQL gestionado en `B1` y `B2`. |
| AWS Lightsail Pricing (`https://aws.amazon.com/lightsail/pricing/`) | `2026-12-01` | Cotización de alternativa descartada en Categoría 1 (`B1`). |
| Google Cloud Pricing (`https://cloud.google.com/pricing`) | `2026-12-01` | Cotización de tercera alternativa en Categoría 1 (`B1`). |
| Alkosto / Ktronix Colombia (`https://www.alkosto.com`) | `2026-12-01` | Precios públicos de tabletas Lenovo Tab y Samsung Tab A9 en `B1` y `B2`. |
| MercadoLibre Colombia Oficial (`https://www.mercadolibre.com.co`) | `2026-12-01` | Precio público de tercera alternativa Xiaomi Redmi Pad SE en `B1`. |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Asistente de IA | Apoyo en la maquetación de las 12 secciones Markdown de la propuesta, el diagrama de arquitectura en `.drawio` y la generación del libro Excel `B2-presupuesto-nuvora.xlsx`. | `B1` a `B7` | Verifiqué que todas las cifras de `B1`, `B2`, `B3`, `B4` y `B7` coincidieran peso por peso con `G3-P1-nuvora`, comprobé las fórmulas de margen sobre precio (`Costo/(1-m)`), IVA 19 % al final y ruta crítica en Excel, y validé los precios públicos de referencia. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: El SRS y la definición del proyecto **Nuvora** (San Pedro Plaza) se formularon en el equipo de 3 aprendices; todo el análisis comparativo, presupuesto, propuesta v1.0, validación, ANS y versión v1.1 de esta entrega son de elaboración individual de `@paulaclaros`.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@paulaclaros` · Fecha: `2026-12-05`

## 10. Lista de chequeo final pre-entrega (Anexo C de `Rubricas_G3.md`)

- [x] Carpeta `G3-P2-nuvora/` ubicada en `02-training-project/01-phase/02-planning/07-technical-proposal/04-evidence-learning/`.
- [x] `README.md` diligenciado con la plantilla oficial y sin datos personales reales.
- [x] Mínimos verificados: 2 categorías × 3 proveedores reales con TCO 36m (`B1`), Excel con 233 fórmulas vivas (`B2`), propuesta v1.0 de 12 secciones + diagrama `.drawio`/`.png` + 7 riesgos + EDT de 12 tareas con ruta crítica (`B3`), presentación de 10 diapositivas (`B4`), acta fechada `2026-12-01` con 5 sugerencias (`B5`), contrato 14 ítems + TDR 8 ítems + ANS 4 métricas (`B6`) y propuesta v1.1 con control de cambios (`B7`).
- [x] Commits propios repartidos en 3 días distintos (`2026-12-01`, `2026-12-02` y `2026-12-05`) antes de las 6:00 a. m. del sábado 5 de diciembre.
