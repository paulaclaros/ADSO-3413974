# Plan de actividades de análisis y cronograma

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA
- **Metodología usada:** Scrum + diagramas UML (con priorización MoSCoW)

---

## 1. Cómo organizamos el trabajo de análisis

Tomando como base la hoja de ruta que habíamos hecho en la semana 17 (`03-execute/17-week/02-optional-activity/Hoja_de_Ruta_Sistema_Toma_de_Asistencias.md`), dividí el trabajo de análisis en **3 bloques cortos (Sprints)** ordenados por prioridad MoSCoW, para no dejar todo para una sola entrega al final.

---

## 2. Tabla de actividades de análisis (8 actividades)

La rúbrica pide mínimo 6 actividades con su responsable, fecha y entregable. Aquí están las 8 actividades que realizamos:

| # | Actividad de análisis | Prioridad (MoSCoW) | Semana / Fecha | Responsable | Qué se entrega (Entregable) |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **1** | **Revisar el problema actual y caracterizar el proyecto:** Analizar por qué tomar asistencia en papel quita tiempo en clase y definir las 4 características del sistema y la metodología. | **Must Have** (Obligatorio) | Sprint 1 · 2026-11-21 | `@paulaclaros` | Documento de caracterización y metodología (`01-caracterizacion-y-metodologia.md`). |
| **2** | **Organizar y separar los requisitos del sistema:** Pasar en limpio lo que necesita el sistema separando los Requisitos Funcionales (`RF-01` al `RF-12`) de los No Funcionales (`RNF-01` al `RNF-06`). | **Must Have** (Obligatorio) | Sprint 1 · 2026-11-21 | `@paulaclaros` | Lista de requisitos y matriz Requisito → Caso de uso (`04-matriz-requisitos-casos-uso.md`). |
| **3** | **Dibujar el diagrama de casos de uso UML:** Definir quiénes usan el sistema (actores), qué funciones están dentro del programa (11 casos de uso) y explicar las relaciones `«include»` y `«extend»`. | **Must Have** (Obligatorio) | Sprint 1 · 2026-11-22 | `@paulaclaros` | Diagrama editable (`03-diagrama-casos-uso.drawio`), imagen (`.png`) y explicación (`03-casos-de-uso-y-relaciones.md`). |
| **4** | **Escribir las 3 plantillas extendidas de casos de uso:** Explicar paso a paso cómo se crea una sesión (`CU-02`), cómo escanea el aprendiz el QR (`CU-04`) y cómo el instructor corrige manual (`CU-07`). | **Must Have** (Obligatorio) | Sprint 2 · 2026-11-23 | `@paulaclaros` | Documento con las 3 plantillas extendidas (`G1-P2/02-plantillas-casos-uso-extendidas.md`). |
| **5** | **Hacer los 2 diagramas de actividades:** Dibujar el paso a paso con calles por actor y decisiones entre corchetes `[...]` para el registro por QR y el registro manual. | **Must Have** (Obligatorio) | Sprint 2 · 2026-11-23 | `@paulaclaros` | Archivos editables `.drawio`, imágenes `.png` y explicación (`G1-P2/01-diagramas-actividades.md`). |
| **6** | **Construir el Modelo de Dominio y el MER:** Separar los conceptos del negocio (10 clases de dominio sin métodos ni llaves) y armar el modelo de datos MER (8 entidades con sus relaciones). | **Must Have** (Obligatorio) | Sprint 2 · 2026-11-24 | `@paulaclaros` | Modelo de dominio (`G1-P2/03-modelo-dominio.*`) y MER (`G1-P2/04-modelo-entidad-relacion.*`). |
| **7** | **Ajustar y rotular el prototipo (mockups):** Marcar cada una de las 4 pantallas con el nombre del caso de uso que le corresponde y quitar la lista pública de nombres en el celular. | **Should Have** (Importante) | Sprint 3 · 2026-11-25 | `@paulaclaros` | Pantallas rotuladas y prototipo HTML (`G1-P2/05-prototipo-inicial.md` y `prototipo-asistencia.html`). |
| **8** | **Aplicar la lista de chequeo, corregir hallazgos y hacer el informe final:** Revisar los archivos con 16 preguntas de control, anotar los 6 cambios que hicimos (antes y después) y armar la tabla de trazabilidad. | **Must Have** (Obligatorio) | Sprint 3 · 2026-11-26 y 2026-11-27 | `@paulaclaros` | Lista de chequeo y ajustes (`G1-P2/06-verificacion-y-ajustes.md`) e informe con trazabilidad (`G1-P2/07-informe-analisis-y-trazabilidad.md`). |

---

## 3. Orden de trabajo por Sprints

```mermaid
flowchart LR
    subgraph S1["Sprint 1 (21 y 22 de nov)"]
        A1["1. Caracterización y metodología"] --> A2["2. Requisitos RF/RNF y matriz"]
        A2 --> A3["3. Diagrama de casos de uso"]
    end
    subgraph S2["Sprint 2 (23 y 24 de nov)"]
        A4["4. Plantillas extendidas (3 casos)"] --> A5["5. Diagramas de actividades (2 flujos)"]
        A5 --> A6["6. Modelo de dominio y MER"]
    end
    subgraph S3["Sprint 3 (25 al 27 de nov)"]
        A7["7. Prototipo con 4 pantallas rotuladas"] --> A8["8. Lista de chequeo, ajustes e informe"]
    end
    S1 --> S2 --> S3
```
