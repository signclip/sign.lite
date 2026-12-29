// share-amber.js in Lite — the touch for amber says where it is; a card that Sign ambered shows shut. The whole one lies in 9-ui/share-amber.js.
const shut = (ctx, n) => Boolean(ctx?.s?.open.get(n)?.shut);
export const amberPart = (ctx) => ({ on: async (n) => ({ state: shut(ctx, n) ? 'shut' : 'later' }), look: async () => null, lookAll: async () => false, step: async () => null, renew: async () => null, paperAll: async () => 0, keyOf: () => null,
  marks: (n) => ({ ambered: false, view: false, closed: 0, locked: shut(ctx, n), readable: null }), forMoons: async () => null, given: () => 0, withPaper: async () => ({ opened: [], kept: [], tried: 0, added: 0 }), knows: async () => false,
  markThere: async () => false, askKeys: async () => [], asked: async () => [], giveDevice: async () => 0, quietDevice: () => {}, objectPaper: async () => null, agreePaper: () => {}, codeOf: async () => '', signs: async () => false, dolphinHolder: async () => null });
