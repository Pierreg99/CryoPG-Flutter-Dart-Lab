/* Build-time inventory; served from the same origin as the Flutter app. */
importScripts('pwa-assets.js');
const prefix = 'cryo-pwa:' + self.registration.scope + ':';
const cacheName = prefix + CRYO_BUILD.id;
const urls = new Set(CRYO_BUILD.files.map(p => new URL(p, self.registration.scope).href));
self.addEventListener('install', event => {
  event.waitUntil((async () => {
    const cache = await caches.open(cacheName);
    try {
      await cache.addAll([...urls].map(url => new Request(url, {cache: 'reload'})));
    } catch (error) {
      await caches.delete(cacheName);
      throw error;
    }
  })());
});
self.addEventListener('activate', event => {
  event.waitUntil((async () => {
    for (const key of await caches.keys()) {
      if (key.startsWith(prefix) && key !== cacheName) await caches.delete(key);
    }
    await self.clients.claim();
  })());
});
self.addEventListener('fetch', event => {
  const request = event.request;
  if (request.method !== 'GET') return;
  const url = new URL(request.url);
  if (!url.href.startsWith(self.registration.scope)) return;
  if (request.mode === 'navigate') {
    // Serve one coherent version until the worker is replaced.
    event.respondWith(caches.open(cacheName).then(cache =>
      cache.match(new URL('index.html', self.registration.scope).href))
      .then(response => response || fetch(request)));
  } else if (urls.has(url.href)) {
    event.respondWith(caches.open(cacheName).then(cache => cache.match(request))
      .then(response => response || fetch(request)));
  }
});
