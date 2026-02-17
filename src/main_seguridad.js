import 'reveal.js/dist/reveal.css';
import 'reveal.js/dist/theme/black.css'; // Tema estándar por ahora
import './style.css';
import Reveal from 'reveal.js';

const deck = new Reveal();
deck.initialize({ hash: true, slideNumber: true });
