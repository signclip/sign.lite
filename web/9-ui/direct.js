// direct.js in Lite — nobody connected. The whole one lies in 9-ui/direct.js.
const none = async () => null;
export const DEFAULT_ICE = [];
export const directPart = () => ({ call: none, invite: none, accept: none, end: () => {}, words: () => {}, signed: () => {}, sendChain: none, sendGrant: none, poll: none, paint: () => {}, layout: () => {}, gesture: () => null, fromLink: none, nearby: none, attach: () => {}, peers: () => [], open: () => [], has: () => false, watch: () => {}, shareDune: () => {}, duneTo: () => new Set(), dunes: () => [] });
