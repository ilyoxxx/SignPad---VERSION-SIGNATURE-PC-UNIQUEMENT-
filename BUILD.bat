const { contextBridge, ipcRenderer } = require('electron');

contextBridge.exposeInMainWorld('signpad', {
  // Réglages
  getSettings: () => ipcRenderer.invoke('get-settings'),
  saveSettings: (settings) => ipcRenderer.invoke('save-settings', settings),
  getAppVersion: () => ipcRenderer.invoke('get-app-version'),

  // Historique (sauvegarde automatique locale dans Documents/SignPad/Historique)
  getHistory: () => ipcRenderer.invoke('get-history'),
  saveSignature: (dataUrl) => ipcRenderer.invoke('save-signature', dataUrl),
  deleteHistoryItem: (id) => ipcRenderer.invoke('delete-history-item', id),
  openHistoriqueFolder: () => ipcRenderer.invoke('open-historique-folder'),
  getHistoriquePath: () => ipcRenderer.invoke('get-historique-path'),

  // Export (PNG / PDF / Word) — utilisable pour la signature en cours OU un élément de l'historique
  exportSignature: (dataUrl, format) => ipcRenderer.invoke('export-signature', { dataUrl, format }),

  // Fenêtre
  windowMinimize: () => ipcRenderer.send('window-minimize'),
  windowMaximize: () => ipcRenderer.send('window-maximize'),
  windowClose: () => ipcRenderer.send('window-close'),
});
