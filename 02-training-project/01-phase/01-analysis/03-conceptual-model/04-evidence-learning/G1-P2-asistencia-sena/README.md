# README de entrega · Guía 1 · Modelo conceptual (Producto 2)

Ruta de entrega en mi fork:
`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/`

Fecha límite: **el sábado 28 de noviembre de 2026 a las 6:00 a. m.** · Criterios y mínimos: `Rubricas_G1.md`.

---

> Este repositorio es público. Me identifico únicamente con mi usuario de GitHub siguiendo la instrucción de privacidad de la guía.

## 1. Datos de la entrega

- **Producto:** P2 modelo de análisis y verificación
- **Usuario de GitHub del autor:** `@paulaclaros`
- **Caso de estudio:** Sistema de Toma de Asistencia SENA
- **Trabajo en equipo del año:** Sí (Equipo del proyecto *Gestor de Asistencia SENA* de la Ficha 3413974; los ajustes de modelos, plantillas, lista de chequeo e informe de esta carpeta los realicé de forma individual)

## 2. Qué reutilicé

| Artefacto | Ruta original en mi fork (semana) | ¿Lo hice solo o en equipo? |
|---|---|---|
| Primer diagrama de clases del sistema | `03-execute/17-week/02-optional-activity/Diagrama_de_clasesP.png` y `03-execute/15-week/02-optional-activity/Diagram De Clases.pdf` | En equipo |
| Ejercicios de MER en Draw.io | `03-execute/21-week/02-optional-activity/mer1.drawio` y `03-execute/21-week/02-optional-activity/mer 2.drawio` | Individual |
| Prototipo HTML inicial del sistema de asistencia | `03-execute/17-week/02-optional-activity/code.html` | En equipo |
| Pruebas de usabilidad del mockup | `03-execute/21-week/02-optional-activity/pruebas_usabilidad_mockup_sena (1).md` | En equipo |
| Documento con los pasos de crear sesión, QR y registro manual | `03-execute/17-week/02-optional-activity/Sistema de Asistencia.docx` | En equipo |

## 3. Qué ajusté

| # | Artefacto | Qué cambié y por qué | Enlace al commit |
|---|---|---|---|
| 1 | **Modelo de Dominio** ([`03-modelo-dominio.drawio`](./03-modelo-dominio.drawio) / [`.png`](./03-modelo-dominio.png) / [`.md`](./03-modelo-dominio.md)) | Al diagrama viejo (`Diagrama_de_clasesP.png`) le quité los métodos de programación y las llaves `id_` para dejar solo los **10 conceptos del negocio**, todos con 2 o más atributos, la herencia desde `UsuarioInstitucional` y la clase de asociación `RegistroAsistencia`. Mejora el **Criterio C3** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena) |
| 2 | **Modelo Entidad-Relación (MER)** ([`04-modelo-entidad-relacion.drawio`](./04-modelo-entidad-relacion.drawio) / [`.png`](./04-modelo-entidad-relacion.png) / [`.md`](./04-modelo-entidad-relacion.md)) | Usando lo aprendido en `mer1.drawio` de la semana 21, armé el **MER completo de Asistencia SENA con 8 entidades** en notación Pata de Gallo, resolviendo las relaciones muchos a muchos con las entidades asociativas `ASISTENCIA` y `FICHA_COMPETENCIA`, y agregando la entidad débil `EXCUSA_SOPORTE`. Mejora el **Criterio C4** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena) |
| 3 | **Prototipo inicial rotulado** ([`05-prototipo-inicial.md`](./05-prototipo-inicial.md) / [`prototipo-asistencia.html`](./prototipo-asistencia.html)) | Mejoré el prototipo de la semana 17 quitando la lista desplegable de nombres en el celular (por privacidad de datos), agregando el reloj de 2 minutos de reserva y poniéndole a las **4 pantallas** un título arriba con el caso de uso que atienden (`CU-02`, `CU-04`, `CU-07` y `CU-09`). Mejora el **Criterio C5** de `Rubricas_G1.md`. | [Ver commits de la carpeta](https://github.com/paulaclaros/ADSO-3413974/commits/main/02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena) |

## 4. Qué construí nuevo

- **2 Diagramas de actividades UML** (`CU-04` escanear QR y `CU-07` registro manual) con calles por actor, decisiones entre corchetes `[...]` y barra paralela `Fork/Join` en [`01-diagramas-actividades.md`](./01-diagramas-actividades.md) (Criterio C1).
- **3 Plantillas extendidas de casos de uso** (`CU-02`, `CU-04` y `CU-07`) siguiendo el Anexo A, con 8 pasos en el flujo principal, flujos alternos y excepciones sin palabras técnicas de código en [`02-plantillas-casos-uso-extendidas.md`](./02-plantillas-casos-uso-extendidas.md) (Criterio C2).
- **Lista de chequeo de 16 criterios (Anexo B)** y **tabla de 6 ajustes con antes y después (Anexo D)** en [`06-verificacion-y-ajustes.md`](./06-verificacion-y-ajustes.md) (Criterios C6 y C7).
- **Informe de análisis (Anexo E)** y **Matriz de trazabilidad completa al 100 % (Anexo C)** en [`07-informe-analisis-y-trazabilidad.md`](./07-informe-analisis-y-trazabilidad.md) (Criterio C8).

## 5. Artefactos entregados

**Producto 2**

- [x] Diagramas de actividades (2 o más): [`01-diagramas-actividades.md`](./01-diagramas-actividades.md), [`01-diagrama-actividades-qr.drawio`](./01-diagrama-actividades-qr.drawio), [`01-diagrama-actividades-qr.png`](./01-diagrama-actividades-qr.png), [`01-diagrama-actividades-manual.drawio`](./01-diagrama-actividades-manual.drawio) y [`01-diagrama-actividades-manual.png`](./01-diagrama-actividades-manual.png)
- [x] Plantillas extendidas de casos de uso (3 o más): [`02-plantillas-casos-uso-extendidas.md`](./02-plantillas-casos-uso-extendidas.md)
- [x] Modelo de dominio: [`03-modelo-dominio.md`](./03-modelo-dominio.md), [`03-modelo-dominio.drawio`](./03-modelo-dominio.drawio) y [`03-modelo-dominio.png`](./03-modelo-dominio.png)
- [x] Modelo entidad-relación: [`04-modelo-entidad-relacion.md`](./04-modelo-entidad-relacion.md), [`04-modelo-entidad-relacion.drawio`](./04-modelo-entidad-relacion.drawio) y [`04-modelo-entidad-relacion.png`](./04-modelo-entidad-relacion.png)
- [x] Prototipo inicial (3 o más pantallas): [`05-prototipo-inicial.md`](./05-prototipo-inicial.md), [`prototipo-asistencia.html`](./prototipo-asistencia.html), [`mockup-cu02-crear-sesion.png`](./mockup-cu02-crear-sesion.png), [`mockup-cu04-escaneo-qr.png`](./mockup-cu04-escaneo-qr.png), [`mockup-cu07-lista-manual.png`](./mockup-cu07-lista-manual.png) y [`mockup-cu09-historial-reportes.png`](./mockup-cu09-historial-reportes.png)
- [x] Lista de chequeo diligenciada (15 o más criterios): [`06-verificacion-y-ajustes.md`](./06-verificacion-y-ajustes.md) (Sección 1 · Anexo B)
- [x] Registro de ajustes y segunda verificación: [`06-verificacion-y-ajustes.md`](./06-verificacion-y-ajustes.md) (Sección 2 · Anexo D)
- [x] Informe de análisis (Anexo E): [`07-informe-analisis-y-trazabilidad.md`](./07-informe-analisis-y-trazabilidad.md) (Sección 1)
- [x] Matriz de trazabilidad (Anexo C): [`07-informe-analisis-y-trazabilidad.md`](./07-informe-analisis-y-trazabilidad.md) (Sección 2)

## 6. Declaración de autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi equipo o de otra fuente está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma (usuario de GitHub y fecha): `@paulaclaros` · `2026-11-27` (Commits realizados el `2026-11-26` y `2026-11-27`)

## 7. Uso de inteligencia artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| Asistente de IA | Apoyo para organizar las tablas de los Anexos A, B, C, D y E en Markdown y pasar los diagramas a formato `.drawio`. | Revisé que las 3 plantillas extendidas y el modelo de dominio no tuvieran palabras técnicas de SQL o código, que las decisiones de los diagramas de actividades coincidieran con las plantillas y que el MER tuviera las 8 entidades de nuestro proyecto. |

## 8. Autocontrol antes del push

- [x] Hice commits propios en al menos 2 días distintos entre la publicación de la guía (sábado 21 de noviembre de 2026) y la entrega.
- [x] No subí el marco documental del instructor, plantillas sin diligenciar ni archivos de otras personas.
- [x] Hice `push` y comprobé en GitHub que la carpeta está publicada.
