// amber-beside.js in Lite — what Sign ambered is known (a key this device keeps, or key notes that lie there) and stays shut: nothing
// readable goes in beside it, my takes wait on this device. The whole one lies in 2-storage/amber-beside.js.
export class AmberedBeside {}
export const keysOfText = () => null, isView = () => false;
export const shutHere = async (store, kept = null) => /[0-9A-Z]{52}/.test(kept ?? '') || (await store.list('amber/knot/').catch(() => [])).length > 0;
