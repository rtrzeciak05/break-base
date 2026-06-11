// Break Base — Created by Trzeciak Radosław
const { contextBridge, ipcRenderer } = require('electron');

const cache = ipcRenderer.sendSync('storage:get-all');

function reloadCache() {
  const fresh = ipcRenderer.sendSync('storage:get-all');
  for (const key of Object.keys(cache)) delete cache[key];
  Object.assign(cache, fresh);
}

contextBridge.exposeInMainWorld('breakBaseStorage', {
  getItem(key) {
    return Object.prototype.hasOwnProperty.call(cache, key) ? cache[key] : null;
  },
  setItem(key, value) {
    cache[key] = String(value);
    ipcRenderer.send('storage:set', key, String(value));
  },
  removeItem(key) {
    delete cache[key];
    ipcRenderer.send('storage:remove', key);
  },
  reloadAll: reloadCache,
});

contextBridge.exposeInMainWorld('breakBaseAPI', {
  isElectron: true,
  getDataDir: () => ipcRenderer.invoke('app:get-data-dir'),
  chooseDataDir: () => ipcRenderer.invoke('app:choose-data-dir'),
  openDataDir: () => ipcRenderer.invoke('app:open-data-dir'),
  onRefreshView: (callback) => {
    ipcRenderer.on('app:refresh-view', () => callback());
  },
});
