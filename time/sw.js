/* CruzOn Time — guarda o aplicativo no aparelho para abrir sem internet.
   A página tenta a internet primeiro (nunca fica numa versão velha);
   ícones vêm do cache. Os registros de ponto ficam no localStorage, não aqui. */
const VERSAO = "cruzon-time-2026-12-07b";
const ESTATICOS = ["./", "./index.html", "./manifest.webmanifest", "./icone.svg",
  "./icone-192.png", "./icone-512.png", "./icone-apple.png", "./icone-mascara.png"];

self.addEventListener("install", ev => {
  ev.waitUntil(caches.open(VERSAO)
    .then(c => Promise.allSettled(ESTATICOS.map(u => c.add(u))))
    .then(() => self.skipWaiting()));
});
self.addEventListener("activate", ev => {
  ev.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k.startsWith("cruzon-time-") && k !== VERSAO).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener("fetch", ev => {
  const req = ev.request;
  if (req.method !== "GET") return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin) return;
  if (req.mode === "navigate" || url.pathname.endsWith("/") || url.pathname.endsWith("index.html")) {
    ev.respondWith(fetch(req)
      .then(r => { const c = r.clone(); caches.open(VERSAO).then(k => k.put(req, c)); return r; })
      .catch(() => caches.match(req, { ignoreSearch: true }).then(r => r || caches.match("./index.html"))));
    return;
  }
  ev.respondWith(caches.match(req).then(hit => {
    const rede = fetch(req).then(r => { if (r && r.status === 200) { const c = r.clone(); caches.open(VERSAO).then(k => k.put(req, c)); } return r; }).catch(() => hit);
    return hit || rede;
  }));
});
