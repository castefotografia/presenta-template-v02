# Guía de Estilo - Reveal.js Custom Theme

Este documento describe la arquitectura y el uso de los archivos de estilo (`src/style.css` y `src/style_brutalism.css`). Está diseñado para garantizar la **intercambiabilidad total** entre temas sin modificar el HTML.

## 1. Reglas de Oro (Mandatarios)

1.  **Centrado Absoluto:** Todo el contenido de las diapositivas debe estar centrado por defecto. Los títulos en caja (`.text-gradient`) deben usar `margin: 0 auto`.
2.  **Límites del Canvas:** Ningún elemento (texto, imagen o caja) puede sobrepasar los límites visuales de la diapositiva. Se utiliza `box-sizing: border-box` globalmente y `overflow: hidden` en las secciones.
3.  **Intercambiabilidad:** Los nombres de las clases CSS DEBEN ser idénticos en todos los archivos de estilo.
4.  **Listas Neobrutalistas:** Las listas deben estar contenidas en bloques con fondo blanco (`#FFFFFF`), texto centrado y sombra sólida para máxima jerarquía visual.

---

## 2. Variables de Diseño (Tokens)

Cada tema define sus propios valores para estas variables, pero los nombres se mantienen:

- `--bg-main`: Fondo principal.
- `--bg-surface`: Superficie de cajas y tarjetas.
- `--accent-mint`: Color de realce primario (Verde/Teal).
- `--accent-purple`: Color de realce secundario (Púrpura/Lavender).
- `--accent-orange`: Color de acción (Naranja/Pink).
- `--accent-cream`: Color base para texto y títulos.

---

## 3. Componentes Visuales

### Imágenes de Apoyo (Visual Support)
- `.img-full`: Ancho 100%, altura máxima controlada (`350px`).
- `.img-half`: Sin flotado lateral (apilamiento vertical), altura máxima controlada.
- `.img-centered`: **RECOMENDADO.** Centrado automático, ancho máximo 40-45%.
- `.img-box`: Imagen circular (150px) para iconos o retratos.

### Contenedores (Layout)
- `.box-surface`: Marco con fondo destacado. Centra su contenido internamente.
- `.grid-4-inline`: Rejilla de 4 columnas para iconos o puntos clave.
- `.divider`: Línea separadora decorativa.

### Listas Neobrutalistas (`<ul>`, `<ol>`)
- **Fondo:** Blanco Puro.
- **Alineación:** Texto centrado (`text-align: center`).
- **Decoración:** Marcador tipo flecha (`→`) integrado en el flujo centrado.

---

## 4. Tipografía y Efectos

- **Títulos en Caja:** Usa `<h1 class="text-gradient">` para títulos destacados enmarcados, centrados y con fondo blanco.
- **Efecto Neón:** `<span class="text-neon">` para resaltar palabras con brillo/fondo.
- **Badges:** `<span class="badge badge-mint">` para etiquetas pequeñas.

---

## 5. Instrucciones para LLMs (Prompting)

> "Asegura que todo el contenido esté centrado (`margin: 0 auto`) y que el uso de paddings/márgenes no cause desbordamiento del canvas (`overflow: hidden`). Las listas deben tener fondo blanco y texto centrado según el Sistema V2 de `ESTILO.md`."
