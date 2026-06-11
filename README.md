# Break Base

Osobista baza **filmów**, **książek** i **gier** — aplikacja desktopowa (Electron).  
Dane lokalnie w JSON. Bez konta, bez chmury.

**Created by Trzeciak Radosław**

![License](https://img.shields.io/badge/license-MIT-green)

## Pobierz

| Platforma | Gdzie |
|-----------|--------|
| **Linux** | ten repozytorium → folder [`linux/`](linux/) |
| **Windows 10/11** | [GitHub Releases](https://github.com/rtrzeciak05/break-base/releases) → `break-base-windows.zip` |
| **Windows 8.1** | [GitHub Releases](https://github.com/rtrzeciak05/break-base/releases) → `break-base-windows-8.1.zip` |

Instrukcje: [`linux/INSTRUKCJA.txt`](linux/INSTRUKCJA.txt), [`windows-10/INSTRUKCJA.txt`](windows-10/INSTRUKCJA.txt), [`windows-8.1/INSTRUKCJA.txt`](windows-8.1/INSTRUKCJA.txt).

## Linux — szybki start

```bash
git clone https://github.com/rtrzeciak05/break-base.git
cd break-base/linux
npm install
npm start
```

Opcjonalnie skrót w menu aplikacji (Linux): `./install-desktop.sh`

## Funkcje

- Kinematografia, Książki, Gry — osobne bazy JSON
- filtry, sortowanie (**★ Priorytetowe**), wyszukiwarka (tytuł + autor)
- priorytet (☆/★) dla *W trakcie* / *Do obejrzenia* / *Do przeczytania* / *Do zagrania*
- backup / import JSON, **F5** odświeża widok

## Licencja

[MIT](LICENSE)
