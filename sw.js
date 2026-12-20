// Offline cache (cache-first). Bump the version string when index.html changes.
const C = "eos-v3";
const FILES = ["./", "index.html", "manifest.json", "config.js"];
self.addEventListener("install", e => e.waitUntil(caches.open(C).then(c => c.addAll(FILES))));
self.addEventListener("activate", e => e.waitUntil(caches.keys().then(k => Promise.all(k.filter(x => x !== C).map(x => caches.delete(x))))));
self.addEventListener("fetch", e => {
  if (e.request.method !== "GET" || !e.request.url.startsWith(self.location.origin)) return;
  e.respondWith(caches.match(e.request).then(r => r || fetch(e.request).then(n => { const x = n.clone(); caches.open(C).then(c => c.put(e.request, x)); return n; }).catch(() => caches.match("index.html"))));
});
