# LC2Navigator Linux

LC2Navigator 2027 Edition - 1st alpha

## LC2Navigator2027 - Alpha v.0.1

## Linux Download Installer

- https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/release-builds/linux/

- <a href="https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/release-builds/linux/exe.zip" target="_blank">LC2Navigator2027 x64 Linux Executable</a>
- <a href="https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/release-builds/linux/gui.zip" target="_blank">LC2Navigator2027 x64 Linux App</a>
- <a href="https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/release-builds/linux/app.zip" target="_blank">LC2Navigator2027 x64 Linux Resources</a>
- <a href="https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/assets.zip" target="_blank">LC2Navigator2027 x64 Linux required assets</a>
- <https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/release-builds/linux/>

# fixing missing libraries

error while loading shared libraries: libnss3.so: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libnss3.so: cannot open shared object file: No such file or directory bedeutet, dass dem Programm eine wichtige Systembibliothek für Sicherheits- und Verschlüsselungsfunktionen (Network Security Services) fehlt.
Dies tritt häufig auf, wenn Anwendungen wie Google Chrome, Chromium, Firefox, VS Code, Electron-Apps, Node.js-Anwendungen (wie Puppeteer) oder Discord auf einem Linux-System (insbesondere minimalistischen Servern oder Docker-Containern) ausgeführt werden.
🛠️ Die Lösung
Sie können die fehlende Bibliothek ganz einfach über den Paketmanager Ihrer Linux-Distribution nachinstallieren. Öffnen Sie Ihr Terminal und führen Sie den passenden Befehl aus:
Für Ubuntu / Debian / Linux Mint / Pop!_OS
bash

sudo apt update
sudo apt install libnss3

Verwende Code mit Vorsicht.
Für CentOS / RHEL / Fedora / Rocky Linux
bash

sudo dnf install nss
# Oder bei älteren Versionen:
sudo yum install nss

Verwende Code mit Vorsicht.
Für Arch Linux / Manjaro
bash

sudo pacman -S nss

Verwende Code mit Vorsicht.
Für Docker-Container (Debian/Ubuntu-basiert)
Fügen Sie diese Zeile zu Ihrem Dockerfile hinzu:
dockerfile

RUN apt-get update && apt-get install -y libnss3 && rm -rf /var/lib/apt/lists/*

Verwende Code mit Vorsicht.
📦 Wichtiger Hinweis für Puppeteer- / Playwright-Nutzer
Falls Sie versuchen, Headless Chrome (z. B. via Puppeteer) auf einem Server zu starten, fehlen oft noch weitere Bibliotheken. Installieren Sie in diesem Fall am besten das gesamte Basispaket für Chromium-Abhängigkeiten:
bash

sudo apt install -y libnss3 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libxkbcommon0 libxcomposite1 libxdamage1 libxrandr2 libgbm1 libasound2

Verwende Code mit Vorsicht.
Falls der Fehler nach der Installation weiterhin besteht, lassen Sie es mich wissen:

    Welche Linux-Distribution nutzen Sie?
    Welches Programm versuchen Sie zu starten?
    Nutzen Sie eine Docker-Umgebung?

KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libatk-1.0.so.0: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libatk-1.0.so.0: cannot open shared object file: No such file or directory bedeutet, dass nun die GTK-Barrierefreiheitsbibliothek (Accessibility Toolkit) auf Ihrem Linux-System fehlt.
Genau wie libnss3.so ist dies eine typische Kernabhängigkeit für grafische Anwendungen, Browser und Headless-Tools wie Puppeteer oder Playwright.
🛠️ Die Lösung
Sie können die fehlende Bibliothek über Ihren Paketmanager nachinstallieren:
Für Ubuntu / Debian / Linux Mint / Pop!_OS
bash

sudo apt update
sudo apt install libatk1.0-0

Verwende Code mit Vorsicht.
Für CentOS / RHEL / Fedora / Rocky Linux
bash

sudo dnf install atk
# Oder bei älteren Versionen:
sudo yum install atk

Verwende Code mit Vorsicht.
Für Arch Linux / Manjaro
Die Bibliothek ist normalerweise Teil des gtk3- oder at-spi2-core-Pakets:
bash

sudo pacman -S at-spi2-core

Verwende Code mit Vorsicht.
Für Docker-Container (Debian/Ubuntu-basiert)
Erweitern Sie Ihr Dockerfile um das Paket:
dockerfile

RUN apt-get update && apt-get install -y libatk1.0-0 && rm -rf /var/lib/apt/lists/*

Verwende Code mit Vorsicht.
💡 Empfehlung: Alle Chromium-/Browser-Abhängigkeiten auf einmal lösen
Wenn Sie versuchen, ein Tool wie Puppeteer, Playwright, VS Code oder Discord auszuführen, werden nach libatk sehr wahrscheinlich noch weitere Bibliotheken (wie libcups, libdrm oder libgbm) als fehlend gemeldet.
Um das Problem endgültig zu lösen, installieren Sie am besten alle typischen Browser-Abhängigkeiten gesammelt (Beispiel für Ubuntu/Debian):
bash

sudo apt update && sudo apt install -y \
  libatk1.0-0 \
  libatk-bridge2.0-0 \
  libnss3 \
  libcups2 \
  libdrm2 \
  libxkbcommon0 \
  libxcomposite1 \
  libxdamage1 \
  libxrandr2 \
  libgbm1 \
  libasound2 \
  libpango-1.0-0 \
  libcairo2

Verwende Code mit Vorsicht.
Falls nach der Installation ein neuer Fehler auftaucht, lassen Sie es mich wissen:

    Welches Programm oder Skript möchten Sie ausführen?
    Erscheint direkt die nächste fehlende .so-Datei?

KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libatk-bridge-2.0.so.0: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libatk-bridge-2.0.so.0: cannot open shared object file: No such file or directory bedeutet, dass nun die Brücken-Bibliothek für die Barrierefreiheit (AT-SPI / ATK-Bridge) auf Ihrem System fehlt.
Wie vermutet, fordert Ihr Programm (sehr wahrscheinlich ein Chromium-basierter Browser oder eine Electron-App) nacheinander alle benötigten Grafik- und Systembibliotheken an.
🛠️ Die Lösung
Installieren Sie das fehlende Paket über den Paketmanager Ihrer Distribution:
Für Ubuntu / Debian / Linux Mint / Pop!_OS
bash

sudo apt update
sudo apt install libatk-bridge2.0-0

Verwende Code mit Vorsicht.
Für CentOS / RHEL / Fedora / Rocky Linux
bash

sudo dnf install at-spi2-atk
# Oder bei älteren Versionen:
sudo yum install at-spi2-atk

Verwende Code mit Vorsicht.
Für Arch Linux / Manjaro
Unter Arch ist diese Komponente bereits im Core-Paket enthalten:
bash

sudo pacman -S at-spi2-core

Verwende Code mit Vorsicht.
Für Docker-Container (Debian/Ubuntu-basiert)
Fügen Sie das Paket zu Ihrem Dockerfile hinzu:
dockerfile

RUN apt-get update && apt-get install -y libatk-bridge2.0-0 && rm -rf /var/lib/apt/lists/*

Verwende Code mit Vorsicht.
🚀 Zeit sparen: Den "Whack-A-Mole"-Prozess beenden
Anstatt jede Bibliothek einzeln nachzuinstallieren, wenn der nächste Fehler aufgibt, können Sie alle verbleibenden Abhängigkeiten für Browser und Electron-Apps sofort auf einmal installieren.
Führen Sie diesen Sammelbefehl aus (für Ubuntu/Debian), um alle potenziell noch fehlenden Grafik-, Sound- und Druckbibliotheken abzudecken:
bash

sudo apt update && sudo apt install -y \
  libatk-bridge2.0-0 \
  libcups2 \
  libdrm2 \
  libxkbcommon0 \
  libxcomposite1 \
  libxdamage1 \
  libxrandr2 \
  libgbm1 \
  libasound2 \
  libpango-1.0-0 \
  libcairo2

Verwende Code mit Vorsicht.
Probieren Sie den Start nach der Installation aus. Falls das Programm danach immer noch stoppt:

    Welche .so-Datei wird jetzt als vermisst gemeldet?
    Handelt es sich bei Ihrem Projekt um ein Node.js-Skript (z.B. Puppeteer)? (Dafür gäbe es einen praktischen CLI-Befehl, der alles automatisch regelt).

KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libcups.so.2: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libcups.so.2: cannot open shared object file: No such file or directory bedeutet, dass Ihrem System die Common UNIX Printing System (CUPS) Bibliothek fehlt, die von Browsern und Electron-Apps standardmäßig geladen wird, um Druckfunktionen bereitzustellen.
🛠️ Die Lösung
Installieren Sie die CUPS-Bibliothek über Ihr Terminal nach:
Für Ubuntu / Debian / Linux Mint / Pop!_OS
bash

sudo apt update
sudo apt install libcups2

Verwende Code mit Vorsicht.
Für CentOS / RHEL / Fedora / Rocky Linux
bash

sudo dnf install cups-libs
# Oder bei älteren Versionen:
sudo yum install cups-libs

Verwende Code mit Vorsicht.
Für Arch Linux / Manjaro
bash

sudo pacman -S cups

Verwende Code mit Vorsicht.
Für Docker-Container (Debian/Ubuntu-basiert)
dockerfile

RUN apt-get update && apt-get install -y libcups2 && rm -rf /var/lib/apt/lists/*

Verwende Code mit Vorsicht.
💡 Ein nützlicher Trick, um Zeit zu sparen
Wenn Sie mit Puppeteer oder Playwright arbeiten, können Sie die Installation aller fehlenden Systembibliotheken komplett automatisieren, anstatt jede .so-Datei einzeln zu jagen:

    Für Puppeteer: Führen Sie einfach im Projektordner npx puppeteer browsers install aus. Das Tool versucht dann, die passenden Systempakete selbst einzurichten.
    Für Playwright: Führen Sie npx playwright install-deps aus. Dieser Befehl installiert vollautomatisch absolut jede OS-Bibliothek, die der Browser jemals brauchen könnte.

Sollte nach libcups.so.2 direkt die nächste Bibliothek fehlen, lassen Sie es mich wissen:

    Welche .so-Datei wird als nächstes blockiert?
    Welches Tool (z. B. Puppeteer, Playwright, Chrome, VS Code) versuchen Sie genau zu starten?

KI-Antworten können Fehler enthalten. Weitere Informationen
install shared libs of electron debian
Um alle für Electron benötigten Shared Libraries unter Debian auf einmal zu installieren und das "Katz-und-Maus-Spiel" mit den Fehlermeldungen zu beenden, können Sie die komplette Liste der Systemabhängigkeiten mit einem einzigen Befehl einrichten.
Führen Sie diesen Befehl aus, um alle erforderlichen Bibliotheken für Electron unter Debian zu installieren:
bash

sudo apt update && sudo apt install -y \
  libatk-bridge2.0-0 \
  libatk1.0-0 \
  libasound2 \
  libcairo2 \
  libcups2 \
  libdbus-1-3 \
  libdrm2 \
  libgbm1 \
  libgdk-pixbuf-2.0-0 \
  libglib2.0-0 \
  libgtk-3-0 \
  libnspr4 \
  libnss3 \
  libpango-1.0-0 \
  libpangocairo-1.0-0 \
  libx11-6 \
  libx11-xcb1 \
  libxcb1 \
  libxcomposite1 \
  libxdamage1 \
  libext6 \
  libxfixes3 \
  libxi6 \
  libxrandr2 \
  librender1 \
  libss1 \
  libxtst6 \
  libxshmfence1 \
  libxkbcommon0

Verwende Code mit Vorsicht.
Für Docker-Container (Dockerfile)
Wenn Sie eine Electron-App (oder Headless-Tools wie Puppeteer/Playwright) in einem Debian-basierten Docker-Container ausführen, fügen Sie stattdessen folgende Zeilen in Ihr Dockerfile ein:
dockerfile

RUN apt-get update && apt-get install -y \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libasound2 \
    libcairo2 \
    libcups2 \
    libdbus-1-3 \
    libdrm2 \
    libgbm1 \
    libgdk-pixbuf-2.0-0 \
    libglib2.0-0 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libx11-6 \
    libx11-xcb1 \
    libxcb1 \
    libxcomposite1 \
    libxdamage1 \
    libext6 \
    libxfixes3 \
    libxi6 \
    libxrandr2 \
    librender1 \
    libss1 \
    libxtst6 \
    libxshmfence1 \
    libxkbcommon0 \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

Verwende Code mit Vorsicht.
⚠️ Wichtiger Hinweis zum Starten von Electron als root
Falls Sie Ihre Electron-Anwendung auf einem Server oder in Docker als root-Benutzer ausführen, wird die App nach der Installation der Bibliotheken eventuell mit einem Sandbox-Fehler abstürzen.
Fügen Sie in diesem Fall beim Starten Ihrer Anwendung das Flag --no-sandbox hinzu:
bash

electron . --no-sandbox
# oder über Ihr npm-Skript, falls so konfiguriert

Verwende Code mit Vorsicht.
Lassen Sie mich wissen:

    Läuft die Anwendung jetzt fehlerfrei an?
    Erhalten Sie stattdessen eine Meldung bezüglich der Sandbox oder des X11-Displays (Gtk-WARNING: cannot open display)?

KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libcups.so.2: cannot open shared object file: No such file or directory
Wenn die Fehlermeldung bezüglich libcups.so.2 nach der Ausführung des Sammelbefehls weiterhin erscheint, liegt das meist an einer von drei Ursachen unter Debian:

    Debian 13 (Trixie) / Testing-Zweig: Der Paketname wurde im Zuge der 64-Bit-Zeitumstellung umbenannt (t64-Transition).
    Architektur-Konflikt (Multi-Arch): Das installierte Electron-Programm ist eine 32-Bit-Anwendung (i386), während Sie standardmäßig nur 64-Bit-Bibliotheken (amd64) installiert haben.
    Der Cache wurde nicht aktualisiert: Die Bibliothek ist physisch vorhanden, aber das System "weiß" es noch nicht. 
    CodeWeavers +2

Verwenden Sie die folgenden Schritte, um das Problem endgültig zu lösen:
Schritt 1: Den dynamischen Linker-Cache erneuern
Häufig kopiert der Paketmanager die Datei an den richtigen Ort, aber das System hat seinen Suchindex noch nicht aktualisiert. Führen Sie diesen Befehl aus: 
DIRESA JUNÍN
bash

sudo ldconfig

Verwende Code mit Vorsicht.
Testen Sie Ihre Anwendung danach erneut.
Schritt 2: Den neuen Debian-Paketnamen testen (Für neuere Debian-Versionen)
Falls Sie eine aktuelle Debian-Version (wie Debian 13 / Trixie) oder ein darauf basierendes System nutzen, heißt das Paket nicht mehr libcups2, sondern libcups2t64. Versuchen Sie dieses zu installieren: 
Debian forums
bash

sudo apt update
sudo apt install -y libcups2t64

Verwende Code mit Vorsicht.
Schritt 3: i386-Architektur aktivieren (Falls es eine 32-Bit-App ist)
Wenn Sie versuchen, eine ältere oder spezifische 32-Bit-Version einer Anwendung auf einem 64-Bit-Debian auszuführen, sucht das Programm nach der 32-Bit-Variante der Bibliothek. Installieren Sie diese wie folgt: 
CodeWeavers +1
bash

# 32-Bit-Architektur im System freischalten
sudo dpkg --add-architecture i386
sudo apt update

# Die 32-Bit-Variante der Bibliothek installieren
sudo apt install -y libcups2:i386

Verwende Code mit Vorsicht.
(Hinweis: Falls Sie auf Debian 13+ sind, lautet der Befehl entsprechend sudo apt install -y libcups2t64:i386)
Schritt 4: Prüfen, wo das System die Datei erwartet
Sollte es immer noch fehlschlagen, können Sie mit ldd genau prüfen, welche Bibliotheken der Electron-Binary fehlen und wo das System danach sucht:
bash

# Ersetzen Sie den Pfad mit dem Pfad zu Ihrer Electron-Ausführungsdatei
ldd ./node_modules/electron/dist/electron | grep -i cups

Verwende Code mit Vorsicht.
Wenn dort not found steht, verrät Ihnen das zumindest, ob der Pfad grundsätzlich nicht durchsucht wird. 
Atera
Lassen Sie mich wissen, wie es läuft:

    Welche Debian-Version (z. B. 12 oder 13) verwenden Sie (cat /etc/debian_version)?
    Hat sudo ldconfig oder das t64-Paket den Fehler behoben?

KI-Antworten können Fehler enthalten. Weitere Informationen
+2

    DIRESA JUNÍN
    Linux Error While Loading Shared Libraries: Cannot Open ...
    02.11.2026 — Usually your package manager will take care of this when you install a new library, but not always, and it won't hurt to run ldcon...
    Atera
    How to fix "Cannot open shared object file
    29.07.2026 — it resolves the most common cause, which is a package that was never installed or got removed. install apt-file with sudo apt upda...
    CodeWeavers
    Missing or broken libcups.so.2 library - CodeWeavers
    05.05.2025 — Missing or broken libcups.so.2 library required for CUPS printer access in office applications. Manual Installation (32-bit Window...

error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory zeigt, dass nun die Direct Rendering Manager (DRM) Bibliothek fehlt. Diese ist für die Hardware-Beschleunigung und Grafikdarstellung von Electron zuständig.
Da das Problem bei libcups und jetzt bei libdrm auftritt, nutzt Ihr System mit hoher Wahrscheinlichkeit eine neuere Debian-Version (wie Debian 13 "Trixie"). Dort wurden im Rahmen der sogenannten t64-Transition fast alle Paketnamen von Systembibliotheken geändert.
Hier sind die passenden Befehle, um das Paket sofort zu installieren:
🛠️ Die Lösung
Führen Sie je nach Ihrer Debian-Version einen der folgenden Befehle aus:
Für aktuelle Debian-Systeme (Debian 13 / Trixie)
Hier wurde das Paket umbenannt. Installieren Sie die t64-Variante:
bash

sudo apt update
sudo apt install -y libdrm2t64

Verwende Code mit Vorsicht.
Für ältere Debian-Systeme (Debian 12 / Bookworm)
Hier gilt noch der klassische Paketname:
bash

sudo apt update
sudo apt install -y libdrm2

Verwende Code mit Vorsicht.
Falls Ihre Electron-App eine 32-Bit-Anwendung ist (Multi-Arch)
Sollte die App die 32-Bit-Version verlangen, installieren Sie diese mit folgendem Befehl (ggf. vorher sudo dpkg --add-architecture i386 ausführen):
bash

sudo apt install -y libdrm2t64:i386  # Für Debian 13+
# oder
sudo apt install -y libdrm2:i386     # Für Debian 12

Verwende Code mit Vorsicht.
💡 Wichtig im Anschluss
Aktualisieren Sie nach der Installation unbedingt den internen Suchindex für Bibliotheken, damit Electron die neue Datei sofort findet:
bash

sudo ldconfig

Verwende Code mit Vorsicht.
Lassen Sie uns das Problem ein für alle Mal lösen. Wenn Sie mir kurz verraten:

    Welche Debian-Version Sie nutzen (Ausgabe von cat /etc/debian_version)

Dann kann ich Ihnen die exakt korrekten Paketnamen für die verbleibenden Bibliotheken aufschreiben, damit Sie nicht jede Datei einzeln installieren müssen!
KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory bedeutet, dass Ihrer Electron-Anwendung das Haupt-Grafik-Toolkit (GTK 3) fehlt, um fensterbasierte Benutzeroberflächen anzuzeigen. 
Debian -- Packages +1
Genau wie bei den Fehlern zuvor liegt die Ursache an der Namensumstellung neuerer Debian-Systeme (Debian 13 / Trixie). Das klassische Paket wurde in die t64-Variante umbenannt. 
GitHub +2
🛠️ Die Lösung
Installieren Sie die GTK 3-Bibliothek mit dem passenden Befehl:
Für aktuelle Debian-Systeme (Debian 13 / Trixie / Testing)
Hier lautet der modernisierte Paketname:
bash

sudo apt update
sudo apt install -y libgtk-3-0t64

Verwende Code mit Vorsicht.
Für ältere Debian-Systeme (Debian 12 / Bookworm)
Hier gilt noch der herkömmliche Paketname:
bash

sudo apt update
sudo apt install -y libgtk-3-0

Verwende Code mit Vorsicht.
Falls die App eine 32-Bit-Architektur erzwingt (Multi-Arch)
Sollte die Anwendung trotz 64-Bit-System explizit nach den 32-Bit-Bibliotheken verlangen: 
GitHub
bash

sudo apt install -y libgtk-3-0t64:i386  # Für Debian 13+
# oder
sudo apt install -y libgtk-3-0:i386     # Für Debian 12

Verwende Code mit Vorsicht.
💡 Wichtiger Folgeschritt
Aktualisieren Sie den Linker-Cache unmittelbar nach der Installation, damit das System die neue .so-Datei registriert: 
bash

sudo ldconfig

Verwende Code mit Vorsicht.
Versuchen Sie nun erneut, Ihre Electron-App zu starten.
Sollte Electron direkt nach der grafischen Oberfläche verlangen, aber auf einem reinen Terminal (z. B. SSH-Server oder Docker-Container) laufen, könnte die Fehlermeldung Gtk-WARNING: cannot open display erscheinen.
Geben Sie mir Bescheid, ob das Programm jetzt erfolgreich startet oder ob ein Display-Fehler ausgegeben wird!
KI-Antworten können Fehler enthalten. Weitere Informationen
+2

    GitHub
    error while loading shared libraries: libgtk-3.so.0 ...
    19.05.2024 — it was able to find the 32 bit version of the library but somehow is not able to find the 64 bit one.
    VMHeaven
    error while loading shared libraries: fix it - VMHeaven
    14.10.2026 — Run ldd on the program to list every missing .so file, find the package that ships each one and install it.
    Debian -- Packages
    Debian -- Details of package libgtk-3-0t64 in trixie
    Package: libgtk-3-0t64 (version 3.24.49-3, source gtk+3.0) in Debian trixie. Description: Shared libraries for GTK, a multi-platfo...

error while loading shared libraries: libgbm.so.1: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libgbm.so.1: cannot open shared object file: No such file or directory bedeutet, dass nun die Generic Buffer Management Bibliothek (Teil der Grafiktreiber-Infrastruktur) fehlt. Electron benötigt diese zwingend für das GPU-Rendering.
Da Ihr Debian-System (höchstwahrscheinlich Debian 13 "Trixie") die modernisierten Paketnamen nutzt, installieren Sie die fehlende Bibliothek mit folgenden Befehlen:
🛠️ Die Lösung
Für aktuelle Debian-Systeme (Debian 13 / Trixie / Testing)
Nutzen Sie den durch die t64-Transition aktualisierten Paketnamen:
bash

sudo apt update
sudo apt install -y libgbm1t64

Verwende Code mit Vorsicht.
Für ältere Debian-Systeme (Debian 12 / Bookworm)
Falls Sie doch auf einer älteren Version aufbauen:
bash

sudo apt update
sudo apt install -y libgbm1

Verwende Code mit Vorsicht.
Wichtiger Anschlussschritt
Aktualisieren Sie direkt im Anschluss den Cache des Systems, damit Electron den neuen Pfad sofort registriert:
bash

sudo ldconfig

Verwende Code mit Vorsicht.
📦 Komplett-Lösung für Debian 13 (Trixie) Docker & Server
Da Sie Schritt für Schritt die Bibliotheken nachinstallieren, laufen Sie auf Debian 13 vermutlich in die geänderten Paketnamen. Wenn Sie alle verbleibenden t64-Bibliotheken für Electron auf einmal installieren möchten, führen Sie diesen Sammelbefehl aus:
bash

sudo apt update && sudo apt install -y \
  libatk-bridge2.0-0 \
  libatk1.0-0t64 \
  libasound2t64 \
  libcairo2 \
  libcups2t64 \
  libdrm2t64 \
  libgbm1t64 \
  libgtk-3-0t64 \
  libnspr4 \
  libnss3 \
  libpango-1.0-0 \
  libxkbcommon0 \
  libxshmfence1
sudo ldconfig

Verwende Code mit Vorsicht.
Versuchen Sie den Start nach der Installation von libgbm erneut.
Sollte Electron nun starten, aber das Terminal einfrieren oder mit einem Sandbox-Fehler (Fatally signaling...) abbrechen, lassen Sie es mich wissen. Starten Sie die App testweise bereits mit dem Parameter:

    electron . --no-sandbox

KI-Antworten können Fehler enthalten. Weitere Informationen
error while loading shared libraries: libasound.so.2: cannot open shared object file: No such file or directory
Der Fehler error while loading shared libraries: libasound.so.2: cannot open shared object file: No such file or directory bedeutet, dass nun die ALSA-Bibliothek (Advanced Linux Sound Architecture) fehlt. Electron benötigt diese standardmäßig, um Audio-Funktionen bereitzustellen (selbst wenn Ihre Anwendung gar keinen Ton abspielt).
Da Sie sich auf einem Debian-System mit den neueren t64-Paketnamen befinden, installieren Sie die Audio-Bibliothek mit den folgenden Befehlen:
🛠️ Die Lösung
Für aktuelle Debian-Systeme (Debian 13 / Trixie / Testing)
Verwenden Sie den modernisierten Paketnamen:
bash

sudo apt update
sudo apt install -y libasound2t64

Verwende Code mit Vorsicht.
Für ältere Debian-Systeme (Debian 12 / Bookworm)
Falls es sich um eine ältere Version handelt:
bash

sudo apt update
sudo apt install -y libasound2

Verwende Code mit Vorsicht.
Wichtiger Anschlussschritt
Erneuern Sie direkt danach den Linker-Cache, damit Electron die Datei sofort findet:
bash

sudo ldconfig

Verwende Code mit Vorsicht.
🛑 Das Spiel beenden: Alle verbleibenden Bibliotheken auf einmal
Da Sie die Abhängigkeiten gerade nacheinander durchgehen, werden als nächstes sehr wahrscheinlich Schrift- und Textbibliotheken wie libpango oder libxkbcommon fehlen.
Wenn Sie jetzt alle restlichen modernen Debian-Bibliotheken für Electron in einem Rutsch installieren möchten, führen Sie diesen finalen Befehl aus:
bash

sudo apt update && sudo apt install -y \
  libasound2t64 \
  libpango-1.0-0 \
  libpangocairo-1.0-0 \
  libxkbcommon0 \
  libxshmfence1 \
  libgdk-pixbuf-2.0-0 \
  libnspr4
sudo ldconfig

### LC2Navigator screenshot

<img src="https://github.com/David-Honisch/LC2Navigator2024/raw/main/LC2Navigator2025/LC2Navigator2026.jpg" alt="LC2Navigator2024 Screenshot" width="400" />

## What is "LC2Navigator" app?

It is a UI Database redirecting IO, News, Links, Grabbing, Server,  Services, Container Orchestration, Building OS Software
and local AI system
based on Electron,Tauri, Apache Cordova, NodeJS Javascript SQLite,Python and many more software, tools and languages...

Please notice:Docker or Podman have to be installed.
Please notice:Java have to be installed.
Please notice:Python have to be installed.

## What is "LC2Navigator" structrure?

	┌─────────────────────────────────────────────────────────────┐
	│               LC2Navigator2027 Desktop App                  │
	└─────────────────────────────────────────────────────────────┘
								▲
								│ execute
								│
	┌─────────────────────────────────────────────────────────────┐
	│      LC2Navigator2027 Desktop Applications                  │
	│                                                             │
	│      - any application                                      │
	│      - ...                                                  │
	└─────────────────────────────────────────────────────────────┘
								▲
								│ requests
								│       

	┌─────────────────────────────────────────────────────────────┐
	│               Apache, PHP, MySQL Service                    │
	│                 (Port 84, Port 3036)                        │
	│  ┌──────────────┐              ┌──────────────┐             │
	│  │   Database   │      AND     │   PHP        │             │
	│  │   Backend    │              │   Backend    │             │
	│  └──────────────┘              └──────────────┘             │
	└─────────────────────────────────────────────────────────────┘
								▲
								│ Token Validation
								│       

	┌─────────────────────────────────────────────────────────────┐
	│                    Authentication Service                   │
	│                      (Port 8000)                            │
	│  ┌──────────────┐              ┌──────────────┐             │
	│  │   Database   │      OR      │     LDAP     │             │
	│  │   Backend    │              │   Backend    │             │
	│  └──────────────┘              └──────────────┘             │
	└─────────────────────────────────────────────────────────────┘
								▲
								│ Token Validation
								│
			┌───────────────────┴───────────────────┐
			│                                       │
	┌───────▼────────┐                    ┌────────▼───────┐
	│   Service 1    │                    │   Service 2    │
	│ User Management│                    │ Data Analytics │
	│  (Port 8001)   │                    │  (Port 8002)   │
	└────────────────┘                    └────────────────┘

This is only the basic structure. There are many applications and services coming soon...	

### Plugin screenshot

<img src="LC2OpenAI.jpg" alt="Plugins screenshot - example: LC2OpenAI Screenshot" width="400" />

### Checking all requirements Plugin screenshot

<img src="req.png" alt="Checking all requirements screenshot" width="400" />

## Source

- <https://letztechance.org>
- <a href="https://www.letztechance.org/">LetzteChance.Org</a>
- <a href="https://www.letztechance.org/vue/">LC powered by vue)</a>
- <a href="https://www.letztechance.org/dist/">LC powered by angular)</a>

## Windows 64 Bit

### Installer

- <a href="https://raw.githubusercontent.com/David-Honisch/Microsoft-Windows/refs/heads/master/LC2Navigator2026/LC2Navigator2026install.exe" target="_blank">LC2Navigator2026 x64 install.exe</a>
- <https://raw.githubusercontent.com/David-Honisch/Microsoft-Windows/refs/heads/master/LC2Navigator2026/LC2Navigator2026install.exe>

The installer is only 32 Bit but the appication is optimized for x64 machines/os.

Permanent Link:
<https://www.letztechance.org/read-20-35.html>

## Linux 64 Bit Installer

(coming soon)
<https://www.letztechance.org/read-20-40.html>

## HomePage - Permanent Link:LC2Navigator2025install.exe (Microsoft Windows x64)

- <https://www.letztechance.org/read-20-35.html> (NOT working !!! Updated coming soon..)

## Logo

<img src="https://www.letztechance.org/assets/img/logo-big.svg" alt="logo" />

# features

This tools has so many features, so i can´t describe them all.
So, i like to descibe the most atractive features like using

- anaylize your local machine (e.g. processes,io, drives, registry)
- anaylize your drives and files
- database (sqlite,h2, mysql, oracle, postgres, sqlserver and mongodb import and export
- build with maven
- build with gradle
- build with ant
- build with node/npm
- build with typescript, vite, vanilla, angular, react  or vue applications
- create csp rules or hashlists of external js
- obfuscatoring
- encrypt/decrypt
- compress/decompress
- automation
- website grabbing and persisting
- use or create python scripts
- use or create rust apps
- use or create go apps
- web llm streaming
- openai, chatgpt,watsonx, gemini
- and so on. All plugins will be updated and reuploaded.

Please notice:All plugins have to be migrated, so please check my homepage and this repository.
Try to update the all plugins to get the current list of migrated plugins.

I will try to update the plugins installation script soon.

Please be patient.

## Basic Requirements

Windows 64
Mac IOS (plugins not supported)
Linux (plugins not supported)

### Note

- Curently only windows x64 builds available.
- 32 Bit Electron build is NOT longer supported

## Plugin Software Requirements (no autoinstall !!)

Python 3
Open JDK 8<

Note:Please install this third party software. Many features or "plugin applications" will not work without it.

## requirements

- jdk 8<
- Python 3.14

## optional

if you like to use all functionalities please install and config:

- docker or/and podman
- jdk 11<
- Maven
- Ant
- Gradle
- Node
- Yarn
- Rust
- Python
- Curl
- go
- more...(see plugin description)

maybe other plugins uses other tools like go and so on...
Please read the requirements of every plugin. Click to installation to install requrired  software.

### Stack

- [electron](http://electronjs.org/)
- [angular](https://angular.dev/)
- [jquery](https://jquery.org/)
- [sqlite](https://sqlite.org/)
- [java](https://java.org/)
- [python](https://python.org/)
- [spring boot](https://spring.io/)
- [typescript](https://www.typescriptlang.org/)
- [webpack](https://webpack.js.org/)

#### Tests

- TODO
more plugins coming soon.. P-)

based on:
[emed java directly](https://github.com/jreznot/electron-java-app)
[jest](https://jestjs.io/)

## used Build tools

Update 06.07.2025:

build tools using

- nsis
- wix
- apache-ant
- apache-maven

packages tools using

- zip
- sql
- bat
- iso
- rpm

# Notice:Deprecated or unsupported Plugins

<a href="https://raw.githubusercontent.com/David-Honisch/LC2Navigator2024/main/LC2Navigator2025/plugins.csv">Plugins.csv</a>

- <https://raw.githubusercontent.com/David-Honisch/Microsoft-Windows/refs/heads/master/LC2Navigator2026/plugins.md>
- <https://raw.githubusercontent.com/David-Honisch/Microsoft-Windows/refs/heads/master/LC2Navigator2026/tools.md>

<a href="https://raw.githubusercontent.com/David-Honisch/Microsoft-Windows/refs/heads/master/LC2Navigator2026/tools.md">Tools</a>

- see <https://www.letztechance.org> to get more information.
 
LC2Navigator supports Excel and XML/XSLT Transformation processing:

- file extension supports
 	- Up to now there is Supports xls|xlsx|xlsm|xlsb|xml|csv|txt|dif|sylk|slk|prn|ods|fods|htm|html based Editor and Converter
<img src="LC2ExcelTransform.jpg" alt="LC2Navigator Screenshot" width="400" />

## Plugin requirements

- JDK 8<
- Docker Desktop
- Python 3x
- PHP 7.x
- CURL
- Maven
- Ant
- MsBuild
- ...

It may be vary.
Please, read the notes of the plugin or any development comments.

## Supported os

<img width="30" alt="windows" src="app-resources/readme/windows.svg?sanitize=true" />
<img width="30" alt="mac" src="app-resources/readme/mac.svg?sanitize=true" />
<img width="30" alt="linux" src="app-resources/readme/linux.svg?sanitize=true" />

## USAGE

- Free ?? yes
- No ads ?? yes

# Plugins and Downloads

- <a href="plugins.md">Plugins</a>
- <a href="tools.md">Tools</a>

Find your download: [https://github.com/David-Honisch/Microsoft-Windows/tree/master/LC2Navigator2024](https://github.com/David-Honisch/Microsoft-Windows/tree/master/LC2Navigator2024)

## Change log

##### 1.1.0

Allow fetch and download a single video

##### 1.0.0

Fetch videos from youtube playlist and download them one by one or all.

## Disclaimer

1. Please use this app for downloading only public resources.
2. The app doesn't store ANY media files ANYWHERE except on the device who use this app.

# License

-
- MIT

## License Notes

- read download license 
- mostly open source resources
- read comments

### Copyright

(c)by <webmaster@letztechance.org>
--------------------------
<http://www.letztechance.org>
<http://www.letztechance.org/contact.html>

## Imprint

<http://www.letztechance.org/imprint.html>
