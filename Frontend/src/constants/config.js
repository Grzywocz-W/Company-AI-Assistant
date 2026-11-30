//config.js
//tu przechowywane s� ustawienia

//export const BASE_URL ="http://127.0.0.1:54557"
export const BASE_URL = import.meta.env.VITE_API_URL ?? 'http://127.0.0.1:8000';