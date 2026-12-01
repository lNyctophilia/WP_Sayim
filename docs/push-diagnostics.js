// Shared by the main PWA, its messaging worker and the local diagnostics page.
(() => {
  const root = new URL('.', self.location.href);
  const dbName = 'wp-sayim-push-diagnostics:' + root.pathname;
  function state(change) {
    return new Promise((resolve, reject) => {
      const open = indexedDB.open(dbName, 1);
      open.onupgradeneeded = () => open.result.createObjectStore('local');
      open.onerror = () => reject(open.error);
      open.onsuccess = () => {
        const db = open.result;
        const tx = db.transaction('local', change ? 'readwrite' : 'readonly');
        const store = tx.objectStore('local');
        let value;
        const read = store.get('state');
        read.onsuccess = () => {
          value = read.result || { enabled: false, active: false, events: [] };
          if (change && change(value)) store.put(value, 'state');
        };
        tx.oncomplete = () => { db.close(); resolve(value); };
        tx.onabort = () => { db.close(); reject(tx.error); };
      };
    });
  }
  function append(value, event) {
    value.events.push({ time: new Date().toISOString(), ...event });
    value.events = value.events.slice(-50);
  }
  self.wpSayimDiagnostics = {
    read: () => state(),
    enable: enabled => state(value => {
      value.enabled = enabled;
      value.active = false;
      if (!enabled) value.events = [];
      return true;
    }),
    tokenSaved: () => state(value => {
      if (!value.enabled) return false;
      value.active = true;
      append(value, { event: 'token-saved' });
      return true;
    }),
    deactivate: () => state(value => {
      if (!value.active) return false;
      value.active = false;
      return true;
    }),
    subscriptionChanged: (hasWindow, hasSubscription) => state(value => {
      if (!value.enabled || !value.active) return false;
      append(value, { event: 'subscription-change', hasWindow, hasSubscription });
      return true;
    }),
    pushReceived: (hasData, title) => state(value => {
      if (!value.enabled || !value.active) return false;
      append(value, { event: 'push-received', hasData: Boolean(hasData), title: title || '' });
      return true;
    }),
  };
})();
