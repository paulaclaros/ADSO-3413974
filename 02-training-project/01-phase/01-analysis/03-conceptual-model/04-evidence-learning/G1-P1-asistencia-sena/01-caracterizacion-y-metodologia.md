# Caracterización del proyecto y elección de metodología

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Sistema de Toma de Asistencia SENA

---

## 1. Caracterización de la solución

Partiendo de lo que ya habíamos trabajado durante el año en el proyecto del **Sistema de Asistencia SENA** (`03-execute/17-week` y `18-week`), acá describo las 4 características principales de nuestro proyecto:

| Característica | Cómo es en nuestro proyecto | Qué significa para nuestro trabajo |
| :--- | :--- | :--- |
| **1. Tipo de proyecto** | Es una **página web para tomar asistencia en el SENA usando un código QR** que cambia cada 20 segundos. También deja que el instructor marque o corrija la asistencia manualmente si un aprendiz no tiene celular o internet, y permite descargar reportes. | Necesitamos que las reglas queden bien claras desde el inicio (por ejemplo, que un aprendiz no pueda registrar asistencia dos veces en la misma clase) y que las pantallas sean fáciles de usar tanto en el computador del salón como en el celular. |
| **2. Tamaño del equipo** | Somos un **grupo pequeño de 4 aprendices** de la ficha 3413974 (y para esta entrega yo realizo los ajustes de análisis de forma individual con mi usuario `@paulaclaros`). | Como somos solo 4 personas, nos comunicamos rápido. No nos sirve una metodología llena de papeleo eterno, sino una forma de trabajo práctica donde todos sepamos qué toca entregar cada semana. |
| **3. Estabilidad de los requisitos** | **Estabilidad media-alta.** La idea principal siempre ha sido la misma (registrar asistencia por ficha y clase), pero en las semanas de práctica le fuimos sumando mejoras necesarias, como hacer que el QR cambie cada 20 segundos para que no le manden foto a compañeros fuera del salón, y dar 2 minutos en el celular para escribir el documento y la clave. | Necesitamos una metodología que nos deje organizar primero lo básico (con la tabla MoSCoW que hicimos en la semana 18) e ir agregando mejoras semana a semana sin dañar lo que ya teníamos. |
| **4. Disponibilidad del cliente** | **Alta (todas las semanas).** En nuestro caso el cliente es el instructor y la parte académica del SENA, a quienes vemos cada semana en las sesiones de formación para mostrarles avances y corregir errores. | Podemos trabajar por entregas cortas semanales, mostrar cómo va quedando el prototipo y ajustar rápido lo que el instructor nos indique. |

---

## 2. Comparación de metodologías de desarrollo

Aquí comparo las 4 metodologías (**RUP, Scrum, XP y RAD**) teniendo en cuenta las características reales de nuestro proyecto:

| Qué comparamos | RUP | Scrum | XP (Extreme Programming) | RAD |
| :--- | :--- | :--- | :--- | :--- |
| **¿Sirve para un equipo pequeño de 4 aprendices?** | **Poco:** RUP está pensado para equipos grandes con muchos cargos separados y pide demasiados documentos largos antes de avanzar. | **Sí, mucho:** Scrum funciona muy bien en grupos pequeños (de 3 a 9 personas) porque las tareas se reparten fácil. | **Sí:** Sirve para grupos pequeños trabajando en parejas, pero se enfoca casi todo el tiempo solo en tirar código. | **Regular:** Sirve para grupos pequeños, pero depende mucho de herramientas automáticas para armar pantallas rápido. |
| **¿Cómo maneja los cambios y mejoras (como el QR de 20 s)?** | **Lento:** Hacer un cambio en RUP obliga a modificar muchos documentos de fases anteriores. | **Muy bien:** Con la lista de tareas ordenada por prioridad (MoSCoW), pudimos hacer primero el registro básico y en la siguiente semana agregar la rotación del QR y los reportes. | **Muy bien:** Acepta cambios todo el tiempo, aunque a veces deja poca documentación escrita de los cambios. | **Regular:** Se enfoca más en que la pantalla se vea rápido que en detallar bien las reglas del negocio. |
| **¿Aprovecha que vemos al instructor cada semana?** | **Regular:** En RUP al cliente se le muestra sobre todo al terminar cada fase grande. | **Excelente:** Scrum trabaja por ciclos cortos (*Sprints* de 1 o 2 semanas), lo que encaja exacto con nuestras revisiones de clase cada semana. | **Difícil:** XP pide que el cliente esté sentado con el equipo todos los días, y nosotros solo tenemos sesión en los horarios de clase. | **Bien:** Hace reuniones seguidas para mirar pantallas con el usuario. |
| **¿Nos ayuda a cumplir con los diagramas UML que pide la guía?** | **Mucho:** RUP usa todos los diagramas UML, pero exige demasiados artefactos que no alcanzamos a hacer en poco tiempo. | **Bien si se combina con UML:** Scrum organiza el trabajo semanal y dentro de las tareas incluimos los diagramas UML necesarios (casos de uso, actividades, dominio y MER). | **Muy poco:** XP casi no hace diagramas ni documentación de análisis. | **Muy poco:** RAD salta directo al prototipo y deja de lado el modelado conceptual. |

---

## 3. Metodología elegida y por qué la escogí

### Metodología seleccionada: **Scrum apoyado con diagramas UML y priorización MoSCoW (Enfoque híbrido)**

*(De acuerdo con la guía, se declara combinación de Scrum para organizar el trabajo semanal + UML para modelar los artefactos de análisis).*

**¿Por qué elegí esta opción para el Sistema de Asistencia SENA?**
1. **Porque somos 4 integrantes y vemos al instructor cada semana:** Con **Scrum** dividimos el trabajo en entregas semanales (*Sprints*) que coinciden con las semanas del trimestre, en vez de llenarnos de trámites pesados como en RUP.
2. **Porque ya usamos MoSCoW en el proyecto:** En la semana 18 clasificamos las funciones con **MoSCoW** (*Must Have* para lo obligatorio como iniciar sesión, crear clase y escanear el QR; y *Should Have* para el historial, reportes en Excel y corrección manual). Eso encaja directo en la lista de tareas (*Product Backlog*) de Scrum.
3. **Porque necesitamos dejar los planos claros antes de programar:** A diferencia de XP o RAD que casi no documentan, al combinar Scrum con los diagramas básicos de **UML** (casos de uso, plantillas, modelo de dominio y MER) dejamos claro cómo funciona el negocio sin perder agilidad.
