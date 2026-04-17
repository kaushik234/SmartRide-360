self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open('smartride-v1').then((cache) => {
      return cache.addAll([
        '/',
        '/index.html',
      ]);
    }).catch((e) => {
      // Fail silently
    }),
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((cacheNames) => {
      return Promise.all(
        cacheNames.map((cacheName) => {
          return caches.delete(cacheName);
        }),
      );
    }),
  );
});

self.addEventListener('fetch', (event) => {
  if (event.request.method !== 'GET') {
    return;
  }

  event.respondWith(
    caches.match(event.request).then((response) => {
      if (response != null) {
        return response;
      }
      return fetch(event.request).then((response) => {
        if (response == null) {
          return response;
        }

        final cache = await caches.open('smartride-v1');
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((e) => null),
  );
});
