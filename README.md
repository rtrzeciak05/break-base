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

## Struktura repozytorium

```
break-base/
├── linux/           ← źródła: npm install && npm start
├── windows-10/      ← instrukcja + pusty data/ (exe w Releases)
├── windows-8.1/     ← instrukcja + pusty data/ (exe w Releases)
└── releases/        ← zipy do wgrania na GitHub Releases (lokalnie)
```

## Linux — szybki start

```bash
git clone https://github.com/rtrzeciak05/break-base.git
cd break-base/linux
npm install
npm start
```

Opcjonalnie skrót w menu: `./install-desktop.sh`

## Funkcje

- Kinematografia, Książki, Gry — osobne bazy JSON
- filtry, sortowanie (**★ Priorytetowe**), wyszukiwarka (tytuł + autor)
- priorytet (☆/★) dla *W trakcie* / *Do obejrzenia* / *Do przeczytania* / *Do zagrania*
- backup / import JSON, **F5** odświeża widok

## Dla developera (Twoja kopia robocza)

Osobny folder `break-base-electron` u Ciebie na dysku to **kopia dev** z `node_modules`, `dist`, Twoją bazą w `data/`.  
To **nie** jest to samo co to repozytorium.

Odświeżenie paczki GitHub po zmianach w kodzie:

```bash
cd ~/Dokumenty/break-base-electron
./packaging/build-win10.sh      # opcjonalnie
./packaging/build-win81.sh      # opcjonalnie
./packaging/zloz-paczki-wysylkowe.sh
./packaging/skladaj-repo-github.sh
cd ~/Dokumenty/break-base
git add -A && git commit -m "Aktualizacja" && git push
# potem wgraj zipy z releases/ na GitHub Releases
```

## Licencja

[MIT](LICENSE)
