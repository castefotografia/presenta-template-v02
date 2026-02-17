import 'reveal.js/dist/reveal.css';
import 'reveal.js/dist/theme/black.css'; 
import './style.css';
import Reveal from 'reveal.js';

// --- SISTEMATIZACIÓN: Detección automática del entorno ---
// Buscamos el parámetro 'export' en la URL (ej: localhost:5173/?export)
const urlParams = new URLSearchParams(window.location.search);
const isExporting = urlParams.has('export');

const deck = new Reveal();

deck.initialize({ 
    // Si isExporting es true, se desactivan los controles para el video
    controls: !isExporting, 
    progress: !isExporting,
    slideNumber: !isExporting,
    
    // Configuraciones de navegación y estética
    hash: true,
    transition: 'slide', // Puedes cambiar a 'fade' o 'convex' según el estilo del DevLog
    
    // Aseguramos que los fragmentos funcionen para el ritmo del guion
    fragments: true 
});
