# README de entrega · Guía 1 · Modelo conceptual (Producto 1)

Ruta de entrega en mi fork:
`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-asistencia-sena/`

Fecha límite: **el sábado 28 de noviembre de 2026 a las 6:00 a. m.** · Criterios y mínimos: `Rubricas_G1.md`.

---

> Este repositorio es público. Me identifico únicamente con mi usuario de GitHub siguiendo la instrucción de privacidad de la guía.

## 1. Datos de la entrega

- **Producto:** P1 plan de análisis y casos de uso
- **Usuario de GitHub del autor:** `@paulaclaros`
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Trabajo en equipo del año:** Sí (Equipo del proyecto *Gestor de Asistencia SENA* de la Ficha 3413974; los ajustes y documentos de esta carpeta los realicé de forma individual)

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Documento con el planteamiento y funciones del sistema | `03-execute/17-week/02-optional-activity/Sistema de Asistencia.docx` | En equipo |
| Hoja de ruta con las fases del proyecto | `03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias.md` | En equipo |
| Trabajo de Ingeniería Inversa, Design Thinking y tabla MoSCoW | `03-execute/18-week/02-optional-activity/Gestor_Asistencia_SENA_21.docx` | En equipo |
| Primer diagrama de casos de uso | `03-execute/17-week/02-optional-activity/Caso-de-usoP.png` y `03-execute/15-week/02-optional-activity/casos de usos.docx` | En equipo |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | **Diagrama de casos de uso** ([`03-diagrama-casos-uso.drawio`](./03-diagrama-casos-uso.drawio) / [`.png`](./03-diagrama-casos-uso.png)) | En el diagrama viejo (`Caso-de-usoP.png`) solo teníamos 5 óvalos y no tenía la caja de frontera. Lo pasé a **11 casos de uso** con nombres de **Verbo + Objeto**, dibujé la frontera del sistema con los 5 actores afuera, agrupé el CRUD de usuarios en un solo caso (`CU-11`) y agregué 3 relaciones `«include»` y 2 `«extend»` explicadas. Esto mejora el **Criterio C4** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-asistencia-sena) |
| 2 | **Lista de requisitos y matriz Requisito → Caso de uso** ([`04-matriz-requisitos-casos-uso.md`](./04-matriz-requisitos-casos-uso.md)) | Tomé las funciones que teníamos en `Sistema de Asistencia.docx` y la priorización MoSCoW de la semana 18, les puse código del **`RF-01` al `RF-12`**, las separé de los **6 Requisitos No Funcionales (`RNF-01` al `RNF-06`)** y armé la tabla que muestra qué caso de uso cubre el 100 % de los requisitos funcionales. Esto mejora el **Criterio C3** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-asistencia-sena) |
| 3 | **Plan de actividades de análisis** ([`02-plan-actividades-analisis.md`](./02-plan-actividades-analisis.md)) | A partir de la hoja de ruta de la semana 17, armé una tabla específica de análisis con **8 actividades** ordenadas con MoSCoW en 3 Sprints, poniéndole a cada una su fecha, responsable (`@paulaclaros`) y el archivo que entrega. Esto mejora el **Criterio C2** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-asistencia-sena) |

## 4. Qué construí nuevo

- **Caracterización del proyecto (con los 4 puntos que pide la guía) y comparación de las 4 metodologías (RUP, Scrum, XP y RAD)** explicando por qué elegimos Scrum combinado con diagramas UML en [`01-caracterizacion-y-metodologia.md`](./01-caracterizacion-y-metodologia.md) (Criterio C1).
- **Archivo editable en Draw.io del diagrama de casos de uso** ([`03-diagrama-casos-uso.drawio`](./03-diagrama-casos-uso.drawio)) y el documento con la explicación en una línea de cada `«include»`, `«extend»` y herencia en [`03-casos-de-uso-y-relaciones.md`](./03-casos-de-uso-y-relaciones.md) (Criterio C4).

## 5. Artefactos entregados

**Producto 1**

- [x] Caracterización de la solución: [`01-caracterizacion-y-metodologia.md`](./01-caracterizacion-y-metodologia.md)
- [x] Comparación de metodologías y selección justificada: [`01-caracterizacion-y-metodologia.md`](./01-caracterizacion-y-metodologia.md)
- [x] Plan de actividades, cronograma y entregables: [`02-plan-actividades-analisis.md`](./02-plan-actividades-analisis.md)
- [x] Diagrama de casos de uso (fuente editable): [`03-diagrama-casos-uso.drawio`](./03-diagrama-casos-uso.drawio) y [`03-casos-de-uso-y-relaciones.md`](./03-casos-de-uso-y-relaciones.md)
- [x] Diagrama de casos de uso (imagen): [`03-diagrama-casos-uso.png`](./03-diagrama-casos-uso.png) y [`03-diagrama-casos-uso.svg`](./03-diagrama-casos-uso.svg)
- [x] Matriz requisito → caso de uso: [`04-matriz-requisitos-casos-uso.md`](./04-matriz-requisitos-casos-uso.md)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@paulaclaros` · `2026-11-27` (Commits realizados el `2026-11-26` y `2026-11-27`)

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente de IA | Apoyo para pasar mis tablas a formato Markdown y organizar el archivo editable `.drawio` del diagrama de casos de uso. | Revisé que todos los requisitos y casos de uso fueran los de nuestro proyecto de Asistencia SENA, corregí la redacción para que fuera clara y verifiqué hacia dónde apuntan las flechas `«include»` y `«extend»`. |

## 8. Autocontrol antes del push

- [x] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega.
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [x] Hice `push` y comprobé en GitHub que la carpeta está publicada.
