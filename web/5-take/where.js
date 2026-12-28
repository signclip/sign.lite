// where.js in Lite — the phone is never asked where it is: no map, so no dune is taken (a browser would ask the person for it). The whole one lies in 5-take/where.js.
const none = async () => null;
export const createWhere = () => ({ refresh: none, now: () => null, point: () => null });
export const cellAt = none, centre = none, outlineOf = async () => [], warm = async () => false, middleNow = () => null, shiftedNow = () => null;
