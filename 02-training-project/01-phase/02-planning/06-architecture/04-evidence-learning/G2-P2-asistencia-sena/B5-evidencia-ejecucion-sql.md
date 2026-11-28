# B5. Evidencia de ejecución real del Script SQL sin errores

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Script ejecutado:** [`B5-script-ddl-asistencia.sql`](./B5-script-ddl-asistencia.sql)

---

## 1. Resumen de verificación de restricciones del Script SQL

- **100 % de las tablas del modelo lógico (`B2`) y diccionario (`B4`) creadas:** `9 de 9 tablas` (`ambientes`, `asistencias`, `competencias`, `excusas_soporte`, `ficha_competencias`, `fichas`, `sesiones_asistencia`, `telefonos_usuario`, `usuarios`).
- **Acciones referenciales `ON DELETE` / `ON UPDATE` declaradas en llaves foráneas:** **12 llaves foráneas** con `ON DELETE CASCADE`, `ON DELETE RESTRICT` y `ON DELETE SET NULL` (supera ampliamente el mínimo exigido de 3 FK con `ON DELETE`).
- **Restricciones `CHECK` de dominio:** **11 restricciones `CHECK`** activas sobre `jornada`, `horas_norma`, `trimestre_programado`, `capacidad`, `rol`, `activo`, `segundos_rotacion_qr`, `estado_sesion`, `estado_asistencia`, `metodo_registro` y `tipo_excusa` (supera el mínimo exigido de 3 `CHECK`).
- **Restricciones `UNIQUE`:** `7 restricciones UNIQUE`, incluyendo la llave compuesta anti-duplicados `UNIQUE (id_sesion, id_aprendiz)` en `asistencias`.

---

## 2. Log real de ejecución en el motor SQL

```text
Motor ejecutado: SQLite 3.50.4 (PRAGMA foreign_keys = ON)
Total de tablas creadas sin errores: 9 de 9 (100 %)

- Tabla `ambientes`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 0
- Tabla `asistencias`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 3
- Tabla `competencias`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 0
- Tabla `excusas_soporte`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 1
- Tabla `ficha_competencias`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 2
- Tabla `fichas`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 0
- Tabla `sesiones_asistencia`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 4
- Tabla `telefonos_usuario`: creada OK | Filas insertadas: 1 | Llaves foraneas activas: 1
- Tabla `usuarios`: creada OK | Filas insertadas: 2 | Llaves foraneas activas: 2
Estado final de la ejecucion: EXIT CODE 0 (0 errores de sintaxis, 0 violaciones de FK/CHECK/UNIQUE)
```
