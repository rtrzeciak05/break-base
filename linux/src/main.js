// Break Base — Created by Trzeciak Radosław
const { app, BrowserWindow, ipcMain, dialog, shell, Menu } = require('electron');
const path = require('path');
const storage = require('./storage');

let mainWindow = null;
let dataDir = null;

const gotLock = app.requestSingleInstanceLock();
if (!gotLock) {
  app.quit();
} else {
  app.on('second-instance', () => {
    if (mainWindow) {
      if (mainWindow.isMinimized()) mainWindow.restore();
      mainWindow.focus();
    }
  });
}

function createWindow() {
  dataDir = storage.getDataDir(app);

  mainWindow = new BrowserWindow({
    width: 1280,
    height: 900,
    minWidth: 900,
    minHeight: 600,
    title: 'Break Base',
    icon: path.join(__dirname, '..', 'assets', 'icon.png'),
    autoHideMenuBar: true,
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: false,
    },
  });

  mainWindow.loadFile(path.join(__dirname, '..', 'app', 'index.html'));

  mainWindow.on('closed', () => {
    mainWindow = null;
  });
}

function buildMenu() {
  const template = [
    {
      label: 'Plik',
      submenu: [
        {
          label: 'Folder danych…',
          click: async () => {
            const dir = await chooseDataDirDialog();
            if (dir && mainWindow) {
              mainWindow.webContents.send('data-dir-changed', dir);
              dialog.showMessageBox(mainWindow, {
                type: 'info',
                title: 'Break Base',
                message: 'Folder danych zmieniony',
                detail: `Nowa lokalizacja:\n${dir}\n\nUruchom ponownie aplikację, aby wczytać dane z nowego folderu.`,
              });
            }
          },
        },
        {
          label: 'Otwórz folder danych',
          click: () => shell.openPath(dataDir),
        },
        { type: 'separator' },
        { role: 'quit', label: 'Zakończ' },
      ],
    },
    {
      label: 'Pomoc',
      submenu: [
        {
          label: 'O programie',
          click: () => {
            if (!mainWindow) return;
            dialog.showMessageBox(mainWindow, {
              type: 'info',
              title: 'Break Base',
              message: 'Break Base',
              detail: 'Osobista baza filmów, książek i gier.\n\nCreated by Trzeciak Radosław',
            });
          },
        },
      ],
    },
    {
      label: 'Widok',
      submenu: [
        {
          label: 'Odśwież',
          accelerator: 'F5',
          click: () => {
            if (mainWindow) mainWindow.webContents.send('app:refresh-view');
          },
        },
        { role: 'toggleDevTools', label: 'Narzędzia deweloperskie' },
        { role: 'togglefullscreen', label: 'Pełny ekran' },
      ],
    },
  ];
  Menu.setApplicationMenu(Menu.buildFromTemplate(template));
}

async function chooseDataDirDialog() {
  const result = await dialog.showOpenDialog(mainWindow, {
    title: 'Wybierz folder na dane (JSON)',
    properties: ['openDirectory', 'createDirectory'],
    defaultPath: dataDir,
  });
  if (result.canceled || !result.filePaths.length) return null;
  const newDir = result.filePaths[0];
  storage.setDataDir(app, newDir);
  dataDir = newDir;
  return newDir;
}

app.setName('Break Base');

app.whenReady().then(() => {
  dataDir = storage.getDataDir(app);
  storage.ensureDataDir(dataDir);
  buildMenu();
  createWindow();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});

ipcMain.on('storage:get-all', (event) => {
  dataDir = storage.getDataDir(app);
  event.returnValue = storage.loadAll(dataDir);
});

ipcMain.on('storage:set', (_event, key, value) => {
  dataDir = storage.getDataDir(app);
  storage.saveKey(dataDir, key, value);
});

ipcMain.on('storage:remove', (_event, key) => {
  dataDir = storage.getDataDir(app);
  storage.removeKey(dataDir, key);
});

ipcMain.handle('app:get-data-dir', () => storage.getDataDir(app));
ipcMain.handle('app:choose-data-dir', () => chooseDataDirDialog());
ipcMain.handle('app:open-data-dir', () => shell.openPath(storage.getDataDir(app)));
