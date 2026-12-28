// dolphin.js in Lite — one form for typed thoughts. The whole one lies in 1-model/dolphin.js.
export const clean = (text) => String(text ?? '').normalize('NFC').trim().replace(/\s+/g, ' ');
