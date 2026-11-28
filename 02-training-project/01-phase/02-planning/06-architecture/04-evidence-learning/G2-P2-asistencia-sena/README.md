# README de entrega · Guía 2: Diseño de la solución (Producto 2)

## 1. Datos de la entrega

| Campo | Valor |
|---|---|
| Producto | P2 (modelo de datos y verificación) |
| Usuario de GitHub del autor | `@paulaclaros` |
| Ficha | 3413974 |
| Caso elegido (nombre del proyecto) | Sistema de Toma de Asistencia SENA |
| Enlace al informe de análisis o SRS del caso (ruta en tu fork) | [`../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md`](../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md) y `03-execute/17-week/02-optional-activity/Sistema de Asistencia.docx` |
| Cuenta de GitHub con la que haces los commits | `@paulaclaros` |

## 2. Origen del insumo y trabajo en equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | El documento inicial de requisitos (`Sistema de Asistencia.docx`) lo elaboramos en un equipo de 4 aprendices durante el año; el informe de análisis de `G1-P2` lo ajusté individualmente. |
| ¿Qué parte del SRS es tuya? | Participé en la definición de las reglas de validación de asistencia única por sesión, estructura de datos de fichas/sesiones y pruebas del prototipo. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | Sí, todos los artefactos de datos, normalización, SQL, seguridad y verificación de esta carpeta (`B1` a `B7`) los hice de forma individual. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | No, ningún otro aprendiz me compartió archivos de esta entrega. |

## 3. Qué reutilicé, qué ajusté y qué hice nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| **B1. Modelo conceptual de datos** | [`B1-modelo-conceptual-datos.md`](./B1-modelo-conceptual-datos.md), [`B1-modelo-conceptual.drawio`](./B1-modelo-conceptual.drawio) y [`B1-modelo-conceptual.png`](./B1-modelo-conceptual.png) | `G1-P2-asistencia-sena/04-modelo-entidad-relacion.drawio` y `03-execute/21-week/02-optional-activity/mer1.drawio` | Reutilicé el MER de `G1-P2` y lo ajusté al diseño de base de datos relacional agregando el atributo multivaluado `{telefonos_contacto}`, verbos activos y cardinalidades mínima y máxima en cada relación. |
| **B2. Modelo lógico relacional** | [`B2-modelo-logico-relacional.md`](./B2-modelo-logico-relacional.md), [`B2-modelo-logico.drawio`](./B2-modelo-logico.drawio) y [`B2-modelo-logico.png`](./B2-modelo-logico.png) | `03-execute/17-week/02-optional-activity/sena_asistencia_.zip` | Transformé las 8 entidades conceptuales en **9 tablas relacionales en 3FN** con todas sus `PK` y `FK`, documentando el cuadro completo de 6 reglas de transformación (incluyendo tabla para atributo multivaluado, entidad débil y relación recursiva). |
| **B3. Evidencia de normalización** | [`B3-normalizacion-0fn-3fn.md`](./B3-normalizacion-0fn-3fn.md) | `nuevo` | Desarrollé paso a paso (`0FN → 1FN → 2FN → 3FN`) la normalización de 2 tablas de nuestro modelo: `ficha_competencias` (con llave compuesta y dependencia parcial) y `asistencias` (con dependencias transitivas hacia aprendiz, sesión y ambiente). |
| **B4. Diccionario de datos** | [`B4-diccionario-datos.md`](./B4-diccionario-datos.md) | `nuevo` | Documenté el 100 % de las 9 tablas y sus 58 columnas con estándar `snake_case`, tipo, tamaño, restricciones (`PK`, `FK`, `NOT NULL`, `UNIQUE`, `CHECK`) y dominio. |
| **B5. Script SQL y evidencia** | [`B5-script-ddl-asistencia.sql`](./B5-script-ddl-asistencia.sql) y [`B5-evidencia-ejecucion-sql.md`](./B5-evidencia-ejecucion-sql.md) | `03-execute/17-week/02-optional-activity/sena_asistencia_.zip` | Amplié el esquema SQL de 6 tablas básicas a las **9 tablas normalizadas**, agregando `password_salt`, 11 restricciones `CHECK`, 12 llaves foráneas con acción `ON DELETE` y ejecutándolo en SQLite 3 sin errores. |
| **B6. Políticas de seguridad y roles** | [`B6-politicas-seguridad-y-roles.md`](./B6-politicas-seguridad-y-roles.md) | `nuevo` | Definí 6 políticas concretas (2 de confidencialidad con `scrypt` hash+sal y `TLS 1.3`, 2 de integridad y 2 de disponibilidad con backups diarios), tratamiento Ley 1581 y matriz de 4 roles contra las 9 tablas. |
| **B7. Lista de chequeo de diseño** | [`B7-lista-chequeo-verificacion-diseno.md`](./B7-lista-chequeo-verificacion-diseno.md) | `nuevo` | Elaboré y apliqué la lista de chequeo de **22 criterios medibles** con severidad (`Crítico`, `Mayor`, `Menor`) sobre `G2-P1` y `G2-P2`, registrando 4 ajustes corregidos. |

**Qué reutilicé (resumen en 3 a 5 líneas):**
Reutilicé mi Modelo Entidad-Relación en notación Chen elaborado para el sistema de asistencia (basado en mi práctica `mer1.drawio` de la semana 21) y la base inicial de tablas SQL que habíamos trabajado en el prototipo de la semana 17 (`sena_asistencia_.zip`).

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen en 3 a 5 líneas):**
Normalicé la base de datos pasando de 6 tablas iniciales (que guardaban competencia y ambiente como texto repetido) a **9 tablas relacionales en 3FN**, agregué la columna `password_salt` separada de `password_hash`, declaré acciones `ON DELETE` (`CASCADE`, `RESTRICT`, `SET NULL`) en las 12 llaves foráneas e incluí 11 restricciones `CHECK`.

**Qué hice completamente nuevo (resumen en 3 a 5 líneas):**
Construí desde cero el cuadro de reglas de transformación conceptual → lógico, el desarrollo paso a paso de normalización `0FN → 3FN` con dependencias funcionales escritas para 2 tablas, el diccionario de datos completo de las 9 tablas, las 6 políticas de seguridad con matriz de 4 roles y la lista de chequeo de 22 criterios aplicada a `G2-P1` y `G2-P2`.

## 4. Autoverificación de mínimos

**Si es P2:**
- [x] B1 Modelo conceptual: ≥ 6 entidades, cardinalidades, ≥ 1 N:M y ≥ 1 1:N
- [x] B2 Modelo lógico: ≥ 8 tablas con PK/FK y cuadro de reglas de transformación
- [x] B3 Normalización: ≥ 2 tablas de 0FN a 3FN con dependencias funcionales (una con llave compuesta y una con dependencia transitiva)
- [x] B4 Diccionario de datos completo
- [x] B5 Script SQL ejecutado sin errores (evidencia adjunta) y `ON DELETE` en ≥ 3 FK
- [x] B6 ≥ 6 políticas de seguridad (con hash y sal en contraseñas y TLS) y matriz de ≥ 3 roles
- [x] B7 Lista de chequeo de ≥ 20 criterios, diligenciada sobre P1 y P2, con evidencia

## 5. Historial de commits

| Día | Qué avancé (mensaje del commit) |
|---|---|
| 2026-11-26 | Sincronización de estructura, guías, rúbricas y modelo conceptual de datos |
| 2026-11-27 | Entrega de modelo lógico, normalización, diccionario, script SQL verificado, políticas y lista de chequeo G2-P2 |

## 6. Uso de inteligencia artificial (declaración obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| Asistente de IA | Apoyo para dar formato Markdown al diccionario de datos de las 9 tablas y verificar la sintaxis DDL del script SQL. | Ejecuté el script `B5-script-ddl-asistencia.sql` en SQLite 3 para comprobar que las 9 tablas, las 12 llaves foráneas con `ON DELETE` y los 11 `CHECK` corrieran sin errores, y verifiqué las dependencias funcionales de 2FN y 3FN en `B3`. |

## 7. Enlaces

- Informe de análisis / SRS del caso: [`../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md`](../../../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-asistencia-sena/07-informe-analisis-y-trazabilidad.md)
- Carpeta de esta entrega en GitHub: `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-asistencia-sena/`
- Otros enlaces de apoyo:
  - [`B1-modelo-conceptual-datos.md`](./B1-modelo-conceptual-datos.md) | [`B2-modelo-logico-relacional.md`](./B2-modelo-logico-relacional.md) | [`B3-normalizacion-0fn-3fn.md`](./B3-normalizacion-0fn-3fn.md) | [`B4-diccionario-datos.md`](./B4-diccionario-datos.md) | [`B5-script-ddl-asistencia.sql`](./B5-script-ddl-asistencia.sql) | [`B5-evidencia-ejecucion-sql.md`](./B5-evidencia-ejecucion-sql.md) | [`B6-politicas-seguridad-y-roles.md`](./B6-politicas-seguridad-y-roles.md) | [`B7-lista-chequeo-verificacion-diseno.md`](./B7-lista-chequeo-verificacion-diseno.md)

## 8. Declaración de autoría

Declaro que los artefactos de esta carpeta son de mi autoría, que lo que reutilicé de mi trabajo del año o de otras fuentes está indicado en la sección 3, que no entregué como propio material del instructor ni de otros aprendices, y que puedo explicar cada artefacto en la verificación oral.

Usuario de GitHub: `@paulaclaros`  Fecha: `2026-11-27`
