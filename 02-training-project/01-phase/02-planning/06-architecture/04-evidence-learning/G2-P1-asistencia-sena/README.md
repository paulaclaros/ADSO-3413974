# README de entrega · Guía 2: Diseño de la solución (Producto 1)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P1 (artefactos de diseño) |
| Usuario de GitHub del autor | `@paulaclaros` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Toma de Asistencia SENA |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | [`../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md`](../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md) y `03-execute/17-week/02-optional-activity/Sistema de Asistencia.docx` |
| Cuenta de GitHub con la que haces los commits | `@paulaclaros` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | El planteamiento inicial (`Sistema de Asistencia.docx` y `Gestor_Asistencia_SENA_21.docx`) lo trabajamos en un equipo de 4 aprendices durante el año; el informe de análisis formalizado en `G1-P2` lo ajusté individualmente. |
| ¿Qué parte del SRS es tuya? | Participé en el levantamiento de requisitos funcionales, priorización MoSCoW y estructuración de los casos de uso y reglas de validación del código QR y registro manual. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí, todos los artefactos de diseño de esta carpeta (`A1` a `A7`) los elaboré y ajusté de forma individual. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No, ningún otro aprendiz me compartió archivos de esta entrega. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| **A1. Ficha de interpretación y plataforma** | [`A1-ficha-interpretacion-y-plataforma.md`](./A1-ficha-interpretacion-y-plataforma.md) | `03-execute/17-week/02-optional-activity/Sistema de Asistencia.docx` y `G1-P1/04-matriz-requisitos-casos-uso.md` | Seleccioné los 12 RF y 6 RNF con su código único y agregué la justificación técnica de Node.js (POO ES6+) y SQL relacional con 3 condiciones concretas del caso. |
| **A2. Diagrama de clases UML** | [`A2-diagrama-clases.md`](./A2-diagrama-clases.md), [`A2-diagrama-clases.drawio`](./A2-diagrama-clases.drawio) y [`A2-diagrama-clases.png`](./A2-diagrama-clases.png) | `03-execute/17-week/02-optional-activity/Diagrama_de_clasesP.png` | Pasé de las 5 clases básicas de la semana 17 a **12 clases/interfaces** con tipos de datos, visibilidad (`+`, `-`, `#`), métodos con parámetros, multiplicidades, composición (`GeneradorTokenQR`, `ExcusaSoporte`), agregación y polimorfismo mediante interfaz. |
| **A3. Patrones de diseño GoF** | [`A3-patrones-diseno.md`](./A3-patrones-diseno.md) | `nuevo` | Apliqué y justifiqué 2 patrones GoF distintos de Singleton sobre el diagrama de clases: **Strategy** (para validar asistencia por QR vs. Manual) y **Factory Method** (para exportar reportes en `.xls` y `.csv`). |
| **A4. Arquitectura y decisiones RNF** | [`A4-arquitectura-y-decisiones-rnf.md`](./A4-arquitectura-y-decisiones-rnf.md), [`A4-diagrama-arquitectura.drawio`](./A4-diagrama-arquitectura.drawio) y [`A4-diagrama-arquitectura.png`](./A4-diagrama-arquitectura.png) | `nuevo` | Definí la arquitectura en 4 capas con API REST, documenté la tabla de decisiones para los 6 RNF y expliqué por qué descartamos microservicios. |
| **A5. Vista de componentes** | [`A5-vista-componentes.md`](./A5-vista-componentes.md), [`A5-vista-componentes.drawio`](./A5-vista-componentes.drawio) y [`A5-vista-componentes.png`](./A5-vista-componentes.png) | `nuevo` | Modelé 7 componentes del sistema indicando sus interfaces provistas y requeridas, dependencias, clases agrupadas y requisitos que atienden. |
| **A6. Vista de despliegue** | [`A6-vista-despliegue.md`](./A6-vista-despliegue.md), [`A6-vista-despliegue.drawio`](./A6-vista-despliegue.drawio) y [`A6-vista-despliegue.png`](./A6-vista-despliegue.png) | `nuevo` | Modelé 4 nodos físicos/ejecución (Celular Aprendiz, PC Instructor, Servidor Node.js y Motor SQL) con sus artefactos, puertos y protocolos (`HTTPS/TLS 1.3 TCP 443`). |
| **A7. Matriz de trazabilidad** | [`A7-matriz-trazabilidad-diseno.md`](./A7-matriz-trazabilidad-diseno.md) | `nuevo` | Construí la matriz que conecta el 100 % de los requisitos funcionales (`RF-01` al `RF-12`) con sus casos de uso, clases de diseño, patrones GoF, componentes y tablas SQL. |

**Qué reutilicé (resumen en 3 a 5 líneas):**
Reutilicé el documento de requisitos `Sistema de Asistencia.docx` y el primer diagrama de clases `Diagrama_de_clasesP.png` que habíamos subido en `03-execute/17-week/02-optional-activity/`, donde ya teníamos identificadas las 5 clases iniciales (`Usuario`, `Aprendiz`, `Instructor`, `Ficha`, `Sesion`, `Asistencia` y `CodigoQR`), así como los requisitos `RF-01` a `RF-12` formalizados en la Guía 1.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen en 3 a 5 líneas):**
Amplié el diagrama de clases de 5 cajas básicas a 12 clases/interfaces bien separadas por responsabilidad, agregándole visibilidad (`+`, `-`, `#`), tipos de datos en todos los atributos, parámetros y tipos de retorno en todos los métodos, relaciones de composición y agregación con multiplicidades completas, y una interfaz polimórfica con dos implementaciones.

**Qué hice completamente nuevo (resumen en 3 a 5 líneas):**
Construí desde cero la aplicación y justificación de los dos patrones GoF (**Strategy** y **Factory Method**), el diagrama de arquitectura en 4 capas con la tabla de decisiones frente a los 6 RNF y la alternativa descartada, la vista de componentes con interfaces provistas y requeridas, la vista de despliegue con 4 nodos y protocolos de red, y la matriz de trazabilidad Análisis → Diseño.

## 4. Autoverificación de mínimos

**Si es P1:**
- [x] A1 Ficha de interpretación: ≥ 8 RF y ≥ 3 RNF con ID; plataforma justificada
- [x] A2 Diagrama de clases: ≥ 8 clases, tipos, métodos, multiplicidades, ≥ 1 composición/agregación y ≥ 1 herencia o interfaz (con ≥ 2 implementaciones)
- [x] A3 ≥ 2 patrones GoF distintos aplicados en el diagrama (al menos uno distinto de singleton)
- [x] A4 Arquitectura con diagrama y tabla de ≥ 3 RNF → decisión
- [x] A5 Vista de componentes: ≥ 5 componentes con interfaces
- [x] A6 Vista de despliegue: ≥ 3 nodos con artefactos y protocolos
- [x] A7 Matriz de trazabilidad análisis → diseño
- [x] Fuente editable e imagen exportada de cada diagrama

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| 2026-11-26 | Sincronización de estructura, guías, rúbricas e insumos base de análisis y diseño |
| 2026-11-27 | Entrega de artefactos de diseño G2-P1 (A1 a A7) con diagramas editables `.drawio` e imágenes `.png` |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente de IA | Apoyo para organizar las tablas Markdown de los artefactos A1 a A7 y generar los archivos `.drawio` de las vistas de arquitectura, componentes y despliegue. | Revisé que el diagrama de clases conservara mi estilo de Draw.io de la semana 17, verifiqué que los patrones Strategy y Factory Method se reflejaran con sus clases y métodos reales en el diagrama A2, y comprobé que todas las clases trazaran a un requisito funcional. |

## 7. Enlaces

- Informe de análisis / SRS del caso: [`../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md`](../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md)
- Carpeta de esta entrega en GitHub: `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-asistencia-sena/`
- Índice rápido de artefactos de esta carpeta:
  - **A1:** [`A1-ficha-interpretacion-y-plataforma.md`](./A1-ficha-interpretacion-y-plataforma.md) — *Decisión principal: Node.js POO + SQL relacional por concurrencia en aula y restricción ACID anti-duplicados.*
  - **A2:** [`A2-diagrama-clases.md`](./A2-diagrama-clases.md) | [`.drawio`](./A2-diagrama-clases.drawio) | [`.png`](./A2-diagrama-clases.png) — *Decisión principal: 12 clases/interfaces con herencia de Usuario, composición de QR/Excusa y polimorfismo de registro.*
  - **A3:** [`A3-patrones-diseno.md`](./A3-patrones-diseno.md) — *Decisión principal: Patrón Strategy para registro QR vs. Manual y Factory Method para exportación `.xls`/`.csv`.*
  - **A4:** [`A4-arquitectura-y-decisiones-rnf.md`](./A4-arquitectura-y-decisiones-rnf.md) | [`.drawio`](./A4-diagrama-arquitectura.drawio) | [`.png`](./A4-diagrama-arquitectura.png) — *Decisión principal: Arquitectura en 4 capas con API RESTful sin saltos de capa.*
  - **A5:** [`A5-vista-componentes.md`](./A5-vista-componentes.md) | [`.drawio`](./A5-vista-componentes.drawio) | [`.png`](./A5-vista-componentes.png) — *Decisión principal: 7 componentes modulares desacoplados por interfaces.*
  - **A6:** [`A6-vista-despliegue.md`](./A6-vista-despliegue.md) | [`.drawio`](./A6-vista-despliegue.drawio) | [`.png`](./A6-vista-despliegue.png) — *Decisión principal: 4 nodos comunicados por HTTPS/TLS 1.3 y persistencia SQL transaccional.*
  - **A7:** [`A7-matriz-trazabilidad-diseno.md`](./A7-matriz-trazabilidad-diseno.md) — *Decisión principal: Cobertura del 100 % de los 12 RF sin clases huérfanas.*

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@paulaclaros`  Fecha: `2026-11-27`
