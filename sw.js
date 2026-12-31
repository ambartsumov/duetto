const NAME = 'duetto-1374319282', FILES = ['./', 'app.css', 'geologica-latin.woff2', 'geologica-cyrillic.woff2', 'app.js', 'mic.js', 'ear.js', 'view.html', 'manifest.webmanifest', 'icon.svg', 'icon-180.png', 'icon-512.png']
addEventListener('install', e => e.waitUntil(caches.open(NAME).then(c => c.addAll(FILES.map(f => new Request(f, { cache: 'reload' })))).then(() => skipWaiting())))
addEventListener('activate', e => e.waitUntil(caches.keys().then(all => Promise.all(all.filter(n => n.startsWith('duetto-') && n !== NAME).map(n => caches.delete(n)))).then(() => clients.claim())))
addEventListener('push', e => { const m = e.data.json(); e.waitUntil(registration.showNotification(m.title, { body: m.body, icon: 'icon-512.png', ...m.tag && { tag: m.tag, renotify: true, requireInteraction: true } })) })
addEventListener('notificationclick', e => { e.notification.close(); e.waitUntil(clients.matchAll({ type: 'window' }).then(all => all[0] ? all[0].focus() : clients.openWindow('./'))) })
addEventListener('fetch', e => {
  if (e.request.method === 'GET' && new URL(e.request.url).origin === location.origin) e.respondWith(caches.match(e.request, { ignoreSearch: true }).then(r => r ?? fetch(e.request)))
})
