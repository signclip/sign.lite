// amber.js in Lite — keys as text and the word of the emergency sheet; nothing ambered is opened. The whole one lies in 1-model/amber.js.
import { toBase32 } from './ids.js';
import { newPassword } from './crypto.js';
export const newKey = () => crypto.getRandomValues(new Uint8Array(32)), keyText = (key) => toBase32(key), newPaperPassword = newPassword, openFile = async () => { throw new Error('ambered: opened in Sign'); };
