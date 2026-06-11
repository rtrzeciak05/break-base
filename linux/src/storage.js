// Break Base — Created by Trzeciak Radosław
const fs = require('fs');
const path = require('path');

const STORAGE_KEYS = {
  mojaBazaKino_v2: 'kinematografia.json',
  mojaBazaKsiazki_v1: 'ksiazki.json',
  mojaBazaGry_v1: 'gry.json',
};

const SETTINGS_FILE = 'settings.json';
const CONFIG_FILE = 'config.json';

function readJson(filePath, fallback) {
  try {
    if (!fs.existsSync(filePath)) return fallback;
    return JSON.parse(fs.readFileSync(filePath, 'utf8'));
  } catch {
    return fallback;
  }
}

function writeJson(filePath, data) {
  fs.mkdirSync(path.dirname(filePath), { recursive: true });
  fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
}

function getAppRoot(app) {
  return app.isPackaged
    ? path.dirname(app.getPath('exe'))
    : app.getAppPath();
}

function getConfigPath(app) {
  return path.join(getAppRoot(app), CONFIG_FILE);
}

function getDefaultDataDir(app) {
  return path.join(getAppRoot(app), 'data');
}

function getDataDir(app) {
  const config = readJson(getConfigPath(app), {});
  const configured = config.dataDir;
  if (configured && fs.existsSync(configured)) return configured;
  return getDefaultDataDir(app);
}

function setDataDir(app, newDir) {
  const configPath = getConfigPath(app);
  const config = readJson(configPath, {});
  config.dataDir = newDir;
  writeJson(configPath, config);
  fs.mkdirSync(newDir, { recursive: true });
  return newDir;
}

function ensureDataDir(dataDir) {
  fs.mkdirSync(dataDir, { recursive: true });
}

function loadAll(dataDir) {
  ensureDataDir(dataDir);
  const cache = {};

  for (const [key, filename] of Object.entries(STORAGE_KEYS)) {
    const filePath = path.join(dataDir, filename);
    if (fs.existsSync(filePath)) {
      cache[key] = fs.readFileSync(filePath, 'utf8');
    }
  }

  const settings = readJson(path.join(dataDir, SETTINGS_FILE), {});
  if (settings.bazaAktywnaKategoria) {
    cache.bazaAktywnaKategoria = settings.bazaAktywnaKategoria;
  }

  return cache;
}

function saveKey(dataDir, key, value) {
  ensureDataDir(dataDir);

  if (STORAGE_KEYS[key]) {
    const filePath = path.join(dataDir, STORAGE_KEYS[key]);
    fs.writeFileSync(filePath, value, 'utf8');
    return;
  }

  if (key === 'bazaAktywnaKategoria') {
    const settingsPath = path.join(dataDir, SETTINGS_FILE);
    const settings = readJson(settingsPath, {});
    settings.bazaAktywnaKategoria = value;
    writeJson(settingsPath, settings);
    return;
  }

  // Inne klucze testowe itp. — ignoruj lub zapisz w settings
  const settingsPath = path.join(dataDir, SETTINGS_FILE);
  const settings = readJson(settingsPath, {});
  settings[key] = value;
  writeJson(settingsPath, settings);
}

function removeKey(dataDir, key) {
  if (STORAGE_KEYS[key]) {
    const filePath = path.join(dataDir, STORAGE_KEYS[key]);
    if (fs.existsSync(filePath)) fs.unlinkSync(filePath);
    return;
  }

  const settingsPath = path.join(dataDir, SETTINGS_FILE);
  const settings = readJson(settingsPath, {});
  delete settings[key];
  writeJson(settingsPath, settings);
}

module.exports = {
  STORAGE_KEYS,
  getAppRoot,
  getDataDir,
  setDataDir,
  getDefaultDataDir,
  ensureDataDir,
  loadAll,
  saveKey,
  removeKey,
};
