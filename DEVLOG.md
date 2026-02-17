# Developer Log - Reveal.js Presentation Project

## [2026-02-14] - Sistema Neobrutalista V2 y Expansión de Recursos

### Añadido
- **Colección de Emojis 3D (v2)**: Ampliación masiva de la librería Microsoft Fluent a **55 iconos**.
    - Nuevas categorías: Trading (monedas, billetes, gráficos), Utilidades (checks, cruces, candados) y Producción (cámaras, micrófonos).
    - Script `download_emojis.ps1` optimizado con lógica de salto para archivos existentes y corrección de rutas remotas.
- **Política de Contención de Canvas**: Implementación de reglas estrictas en CSS para evitar desbordamientos visuales.
    - Uso de `overflow: hidden` y `display: flex` centrado en todas las slides.
    - Escalado responsivo de imágenes y tipografía para asegurar la visibilidad total del contenido.

### Cambios
- **Rediseño de Listas Neobrutalistas**: Upgrade visual con fondo blanco puro (`#FFFFFF`), texto centrado y sombras sólidas de 6px para máxima jerarquía.
- **Refactor de Títulos en Caja**: La clase `.text-gradient` (ahora con fondo blanco y sombra azul soft) se ha convertido en un bloque centrado mediante `margin: 0 auto`.
- **Actualización de ESTILO.md**: Documentación de las "Reglas de Oro" (Centrado absoluto, Límites de canvas e Intercambiabilidad total) para asegurar la persistencia del sistema en futuros proyectos.
- **Sincronización de Temas**: Ajustes de compatibilidad en `style.css` y `style_brutalism.css` para garantizar que el cambio de tema no rompa el layout de las imágenes.

---

## [2026-02-13] - Sistema de Estilos Intercambiables (Brutalismo Soft-Pop)

### Añadido
- **style_brutalism.css**: Nuevo archivo de estilo con estética "Brutalismo Soft-Pop". Utiliza la tipografía Unigeo para títulos y Urbanist para cuerpo.
- **Variante Unigeo Extrabold**: Implementada carga de fuente Unigeo con peso 800 para títulos `h1`.

### Cambios
- **Abstracción de Estilo**: Se ha consolidado la estrategia de desacoplar el contenido (`index.html`) del diseño visual. 
- **Consistencia de Nomenclatura**: `style_brutalism.css` mantiene exactamente la misma estructura de componentes y nombres de clases que el sistema original. Esto garantiza que se pueda cambiar el estilo de la presentación sin modificar el HTML, `ESTILO.md` o `RULES.md`.
- **Corrección de Rutas**: Ajuste de rutas de fuentes locales para mayor robustez en el nuevo archivo de estilos.

## [2026-02-13] - Sistema de Componentes y Paleta Extendida

### Añadido
- **Componente `box-highlight`**: Un nuevo contenedor para ideas clave o "insights".
    - Versión original en **Orange**.
    - Variaciones semánticas en **Blue**, **Yellow** y **Teal**.
- **Paleta de Colores "Code Style"**: 7 nuevos colores inspirados en VS Code para dar un aire técnico al proyecto:
    - `code-green` (#6A9955)
    - `code-orange` (#CE9178)
    - `code-blue` (#569CD6)
    - `code-yellow` (#DCDCAA)
    - `code-teal` (#4EC9B0)
    - `code-sky" (#9CDCFE)
    - `code-moss` (#B5CEA8)
- **Catálogo de Estilos**: Actualización de `prueba.html` para mostrar todos los componentes y la paleta completa de 12 colores.

### Cambios
- **Renombrado Semántico**: El componente inicial `box-orange-trans` pasó a llamarse `.box-highlight` para permitir variaciones de color sin perder coherencia.
- **Rediseño de Color Base**: Se ha establecido el color **Cream** (#F0EBEB) como el color por defecto para todos los Títulos (H1, H2, H3) y texto de cuerpo, reservando los acentos cromáticos para resaltar conceptos.
- **Iconografía**: Se ha mantenido el uso de Emojis por preferencia estética, integrándolos dentro de los nuevos componentes.

### Documentación y Reglas
- **ESTILO.md**: Actualizado con la nueva arquitectura de colores y componentes.
- **RULES.md**: Añadida la sección 9 que obliga al uso de la paleta completa de 12 colores y prohíbe las slides monocromáticas.

## [2026-02-13] - Sistema de Plantillas (Temas) e Intercambiabilidad

### Añadido
- **style_brutalism.css**: Nuevo archivo de estilo basado en la estética Neobrutalista (bordes de 4px, sombras duras, cero redondeo).
- **prueba_brutalism.html**: Archivo de previsualización para el nuevo tema.

### Cambios
- **Arquitectura de Intercambiabilidad**: Se establece como norma crítica que **todos los archivos de estilo deben compartir exactamente los mismos nombres de clases CSS** definidos en `ESTILO.md`.
- **Propósito**: Permitir que `index.html` sea agnóstico al estilo, pudiendo alternar entre plantillas (ej. `style.css` vs `style_brutalism.css`) simplemente cambiando la etiqueta `<link>`.
- **Sincronización de Componentes**: Cualquier nuevo componente visual debe ser implementado con su variante estética correspondiente en todos los archivos de estilo disponibles.
