# A1. Formato propio de ficha técnica

- **Autora (GitHub):** `@paulaclaros`
- **Ficha:** `3413974` — Análisis y Desarrollo de Software (ADSO)
- **Proyecto:** Nuvora — Plataforma de Promociones, Directorio y Plazoleta de Comidas (Centro Comercial San Pedro Plaza)
- **Estándares en los que se basa este formato:** **ISO/IEC 25010:2023** (características de calidad de producto de software: desempeño, seguridad, confiabilidad, compatibilidad y usabilidad) e **ISO/IEC/IEEE 29148:2018** (estructura verificable de requisitos y especificaciones técnicas).

---

## 1. Regla de uso y neutralidad tecnológica del formato

Este formato propio cuenta con **14 campos estructurados** (el mínimo exigido en la rúbrica es 12) y se aplica de forma uniforme en las **4 fichas técnicas** del archivo [`A2-fichas-tecnicas-diligenciadas.md`](./A2-fichas-tecnicas-diligenciadas.md):
- Cada característica técnica debe escribirse con **valor numérico, unidad de medida y método concreto de verificación** (se prohíben adjetivos vagos como *"rápido"*, *"seguro"* o *"bueno"* sin número).
- **Neutralidad tecnológica:** Ninguna ficha puede exigir una marca o modelo comercial específico como requisito obligatorio, salvo que se justifique técnicamente por compatibilidad con una infraestructura ya existente.

---

## 2. Plantilla del Formato de Ficha Técnica (14 Campos)

| # | Campo de la Ficha Técnica | Qué se diligencia en este campo |
| :---: | :--- | :--- |
| **1** | **Código de ficha** | Identificador único según tipo (`FT-SW-01` para software/servicio o `FT-HW-01` para hardware/infraestructura). |
| **2** | **Nombre del componente o solución** | Nombre genérico y técnico del bien o servicio (sin nombres comerciales obligatorios). |
| **3** | **Categoría** | Clasificación: `Software propio`, `Servicio en la nube (PaaS/DBaaS)`, `Hardware de punto de venta` o `Infraestructura / Estación de trabajo`. |
| **4** | **Versión y fecha** | Versión de la ficha (`v1.0`) y fecha de elaboración (`AAAA-MM-DD`). |
| **5** | **Estándar base del formato** | Referencia técnica usada para estructurar los criterios (`ISO/IEC 25010:2023` / `ISO/IEC/IEEE 29148`). |
| **6** | **Descripción y propósito en el proyecto** | Qué función cumple este componente dentro de la plataforma **Nuvora** en San Pedro Plaza. |
| **7** | **Cantidad y unidad de medida** | Cantidad necesaria según la variante del escenario (`Variante A`) y su unidad (ej. `1 plataforma`, `1 instancia mensual`, `2 unidades`, `3 equipos`). |
| **8** | **Características técnicas medibles (mínimo 6)** | Subtabla obligatoria con 4 columnas:<br>`Parámetro técnico` \| `Valor mínimo exigido` \| `Unidad` \| `Método de verificación` |
| **9** | **Compatibilidad e interoperabilidad** | Sistemas operativos, navegadores, protocolos de red (`HTTPS/TLS 1.3`, `REST/JSON`, `SQL`) o dispositivos con los que debe trabajar sin errores. |
| **10** | **Normas y estándares aplicables** | Leyes colombianas (`Ley 1581/2012`, `Ley 23/1982`, `Decisión 351/1993`, `Ley 1273/2009`) y normas técnicas (`ISO/IEC 25010`, `WCAG 2.2`, `RETIE` para equipos eléctricos). |
| **11** | **Garantía, nivel de servicio (SLA) y soporte** | Tiempo de garantía de fábrica o garantía de corrección de defectos, disponibilidad mensual exigida (`99,0 %` en Variante A) y horario de soporte. |
| **12** | **Condiciones de licenciamiento** | Tipo de licencia aceptada (comercial, suscripción, open source permisiva) y obligaciones de uso. |
| **13** | **Condiciones de entrega, instalación y aceptación** | Forma de entrega (repositorio + despliegue en nube, o equipo nuevo en caja con factura legal) y prueba de recibo a satisfacción. |
| **14** | **Observaciones y neutralidad tecnológica** | Aclaraciones operativas, supuestos de la Variante A y declaración expresa de que no se exige marca específica. |
