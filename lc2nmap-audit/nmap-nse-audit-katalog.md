# Defensiver Audit-Katalog wichtiger Nmap-NSE-Skripte

> **Geltungsbereich:** Dieser Katalog dient ausschließlich autorisierten Sicherheitsprüfungen auf eigenen Systemen oder mit dokumentierter Freigabe des Eigentümers. Er beschränkt sich auf informationsgewinnende bzw. möglichst schonende Prüfungen. Keine Anleitung in diesem Dokument beschreibt Ausnutzung, Persistenz, Umgehung, Passwortangriffe oder andere offensive Schritte.

## 1. Leitplanken für sichere NSE-Prüfungen

- **Schriftlicher Scope zuerst:** Zielnetze, Zielnamen, Zeitfenster, zulässige Ports, Rate-Limits und Ansprechpartner festhalten.
- **Gezielt statt pauschal:** Nicht unkritisch `-sC`, `--script default` oder breite Kategorien einsetzen. Skriptkategorien beschreiben keine Garantie für Nebenwirkungsfreiheit.
- **Version und Skripttext prüfen:** Vor dem Lauf `nmap --script-help <skript>` nutzen; auf dem Prüfhost `nmap --version` dokumentieren. Die Download-Seite nennt derzeit Nmap **7.993** als stabile Ausgabe (Abruf: 26.11.2026); Paketstände können abweichen.
- **Konservativ scannen:** Bekannte Ports und explizite Skriptnamen wählen, geringe Parallelität/Rate vereinbaren und produktive, besonders empfindliche Systeme bevorzugt in einem Wartungsfenster prüfen.
- **Daten minimieren:** NSE-Ausgaben können Zertifikatsnamen, Header, Versionen, Domäneninformationen, Freigaben oder Konfigurationsdetails enthalten. Ergebnisse geschützt ablegen und nur an Berechtigte verteilen.
- **Befunde verifizieren:** Ein NSE-Hinweis ist kein abschließender Nachweis. Gegen Herstellerhinweise, Konfiguration, Patchstand und Asset-Kontext prüfen. Bei möglicher Schwachstelle nicht weiter testen, sofern der Auftrag das nicht ausdrücklich erlaubt.

**Platzhalter:** `audit.example.test` steht für ein freigegebenes Ziel; `192.0.2.10` ist eine Dokumentationsadresse. Ports nur an den vereinbarten Dienst anpassen.

## 2. Grundmuster für nachvollziehbare Audits

```bash
# Versionserkennung plus explizit benannte, zulässige Skripte
nmap -sV -p 443 --script ssl-cert,ssl-enum-ciphers audit.example.test

# Ergebnisse maschinenlesbar und prüfbar ablegen
nmap -sV -p 80,443 --script http-headers,http-security-headers -oA web-audit audit.example.test

# Lokal verfügbare Beschreibung, Argumente und Kategorien kontrollieren
nmap --script-help ssl-cert
```

`-sV` verbessert die Zuordnung von Diensten; die Skriptauswahl bleibt hier explizit. Ergebnisse in XML (`-oX`) oder allen Standardformaten (`-oA`) unterstützen Audit-Trails, müssen aber wie Sicherheitsdaten geschützt werden.

---

## 3. Discovery und Dienstkontext

### Zweck
Schonende Basisinformationen erfassen: sichtbare Dienstbanner, SSH-Hostschlüssel und – wo in der Freigabe enthalten – RDP-Domänen-/NTLM-Metadaten. Das unterstützt Inventarisierung und spätere Härtungsbewertungen.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `banner` | Liest einfache Dienstbanner zur Inventarisierung. | Banner sind unvollständig oder irreführend möglich. |
| `ssh-hostkey` | Erfasst SSH-Hostschlüsselfingerprints; nützlich für Schlüsselwechsel- und Duplikatsprüfungen. | Fingerprints sind sicherheitsrelevante Metadaten. |
| `rdp-ntlm-info` | Liefert bei RDP häufig Domänen-/Produktinformationen für Asset-Zuordnung. | Nur bei explizit freigegebenem RDP-Umfang; Ausgaben können interne Namensdaten enthalten. |

### Sichere Beispielaufrufe

```bash
nmap -sV -p 22 --script banner,ssh-hostkey audit.example.test
nmap -sV -p 3389 --script rdp-ntlm-info 192.0.2.10
```

### Risiken/Hinweise
Auch reine Metadatenabfragen erzeugen Verbindungen und können Log-/Alarmereignisse auslösen. Keine Namens- oder Brute-Force-Skripte verwenden, sofern sie nicht explizit beauftragt und auf ihre Wirkung geprüft wurden.

**Dokumentation:** [NSE: Network Discovery](https://nmap.org/book/nse.html#nse-network-discovery) · [NSEDoc](https://nmap.org/nsedoc/)

---

## 4. Service- und TLS-Analyse

### Zweck
Transportverschlüsselung, Zertifikatsinformationen und unterstützte Kryptoparameter sichtbar machen. Dies hilft bei der Bewertung von Ablaufdaten, Namensbezug und veralteten Protokoll-/Cipher-Konfigurationen.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `ssl-cert` | Liest Zertifikat, Aussteller, Laufzeit und Namen. | Zertifikatsdaten können interne DNS-Namen offenlegen. |
| `ssl-enum-ciphers` | Ermittelt angebotene TLS-Versionen und Cipher-Suites. | Mehrere Handshakes; bei Altgeräten nur im Wartungsfenster. |
| `ssl-date` | Vergleicht TLS-Serverzeit mit lokaler Zeit. | Nur Indikator; Zeitsynchronisation separat prüfen. |
| `ssh2-enum-algos` | Erfasst angebotene SSH-Kryptoverfahren. | Keine Anmeldung, aber mehrere SSH-Verhandlungen. |
| `ssh-hostkey` | Erfasst Hostschlüssel zur Governance-/Fingerprinterfassung. | Schlüsselmaterial nicht unnötig breit verteilen. |

### Sichere Beispielaufrufe

```bash
nmap -sV -p 443 --script ssl-cert,ssl-enum-ciphers,ssl-date audit.example.test
nmap -sV -p 22 --script ssh2-enum-algos,ssh-hostkey audit.example.test
```

### Risiken/Hinweise
Für virtuelle Hosts kann das Zertifikat ohne korrekten Servernamen vom erwarteten Dienst abweichen. Ergebnisse daher gegen Load-Balancer-, SNI- und Architekturkontext validieren. Keine TLS-Downgrade-, Last- oder Handshake-Flood-Tests ausführen.

**Dokumentation:** [NSEDoc: ssl-cert](https://nmap.org/nsedoc/scripts/ssl-cert.html) · [ssl-enum-ciphers](https://nmap.org/nsedoc/scripts/ssl-enum-ciphers.html) · [ssh2-enum-algos](https://nmap.org/nsedoc/scripts/ssh2-enum-algos.html)

---

## 5. HTTP-Härtung

### Zweck
Webserverantworten und sichtbare Sicherheitsmechanismen erfassen, ohne Inhalte zu verändern: Header, Cookie-Attribute, HTTP-Methoden, Titel und öffentlich referenzierte Pfade.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `http-headers` | Erfasst Antwortheader, z. B. Caching, Serverkennung oder Redirects. | Header können Tokens oder interne Hinweise enthalten; Ausgaben schützen. |
| `http-security-headers` | Prüft sichtbare Security-Header wie HSTS/CSP/X-Frame-Options. | Fehlende Header sind kontextabhängig, kein automatischer Mangel. |
| `http-cookie-flags` | Bewertet sichtbare Cookie-Attribute (`Secure`, `HttpOnly`, `SameSite`). | Nur unauthentifizierte/vereinbarte Pfade prüfen; keine Sessions verwenden. |
| `http-methods` | Ermittelt erlaubte HTTP-Methoden per `OPTIONS`. | Sondermethoden nicht ausführen; Ergebnis gegen Proxy-/App-Kontext prüfen. |
| `http-title` | Liest Seitentitel zur Asset-Zuordnung. | Kann veraltete oder generische Hinweise liefern. |
| `http-robots.txt` | Liest öffentlich ausgelieferte `robots.txt`. | Pfade nicht automatisch weiter untersuchen; sie können sensibel sein. |

### Sichere Beispielaufrufe

```bash
nmap -sV -p 80,443 --script http-headers,http-security-headers,http-cookie-flags audit.example.test
nmap -sV -p 80 --script http-methods,http-title,http-robots.txt 192.0.2.10
```

### Risiken/Hinweise
`http-methods` nur zur Feststellung nutzen; keine schreibenden Methoden ausprobieren. `robots.txt` ist keine Zugriffserlaubnis. Inhalte, Endpunkte und Headerdaten gemäß Auftrag behandeln; keine Verzeichnis-Brute-Force- oder Exploit-Skripte kombinieren.

**Dokumentation:** [NSEDoc: HTTP-Skripte](https://nmap.org/nsedoc/categories/http.html) · [http-security-headers](https://nmap.org/nsedoc/scripts/http-security-headers.html)

---

## 6. SMB – read-only und minimalinvasiv

### Zweck
SMB-Versionen, Aushandlungs- und Signierungseinstellungen sowie Basis-OS-Informationen für Hardening und Asset-Management bestimmen.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `smb-protocols` | Listet unterstützte SMB-Protokollversionen. | Alte Protokolle sind ein Hardening-Signal; Ergebnis prüfen. |
| `smb2-security-mode` | Zeigt SMB2/3-Signierungsmodus. | Signierung ist kontextabhängig, aber zentral für Risikobewertung. |
| `smb-security-mode` | Prüft Sicherheitseinstellungen bei SMB1. | SMB1 möglichst nur gezielt abfragen; Altumgebungen sind empfindlich. |
| `smb-os-discovery` | Liefert Basisdaten über SMB für die Inventarisierung. | Kann Namen/Workgroup/OS-Hinweise ausgeben; Daten schützen. |
| `smb-enum-shares` | Listet zugängliche Freigaben, wenn das ausdrücklich im Scope ist. | **Nur nach expliziter Freigabe**: Freigabenamen sind sensible Informationen; keine Dateien lesen, schreiben oder ändern. |

### Sichere Beispielaufrufe

```bash
nmap -sV -p 445 --script smb-protocols,smb2-security-mode,smb-os-discovery audit.example.test
nmap -sV -p 445 --script smb-enum-shares 192.0.2.10
```

### Risiken/Hinweise
SMB-Skripte können Authentifizierungs- und Audit-Logs erzeugen. Keine Skripte mit `brute`, `exploit`, `psexec`, `webexec` oder schreibenden Aktionen einsetzen. Freigabenamen, Domänen und Rechnernamen als vertraulich einstufen.

**Dokumentation:** [NSEDoc: SMB-Skripte](https://nmap.org/nsedoc/categories/smb.html) · [smb-protocols](https://nmap.org/nsedoc/scripts/smb-protocols.html) · [smb2-security-mode](https://nmap.org/nsedoc/scripts/smb2-security-mode.html)

---

## 7. Datenbanken – Informationsabfragen ohne Anmeldung

### Zweck
Erreichbarkeit und exponierte Produkt-/Versionsinformationen erkennen, ohne Kennwörter zu raten oder Daten zu verändern. Für tiefergehende Konfigurationsprüfungen sind ausdrücklich bereitgestellte, least-privileged Auditkonten und ein separater Auftrag erforderlich.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `mysql-info` | Liest MySQL-Handshakedaten wie Version/Capabilities. | Keine Zugangsdaten übergeben; Versionen allein sind nicht beweisend. |
| `ms-sql-info` | Erkennt Microsoft-SQL-Instanzen und Basisinformationen. | Instanzdaten können Architekturdetails offenlegen. |
| `oracle-tns-version` | Fragt Oracle-TNS-Versionsinformationen ab. | Nur auf vereinbarten Listener-Ports einsetzen. |
| `mongodb-info` | Liest verfügbare MongoDB-Informationsdaten. | Keine Datenbankinhalte abrufen; Zugriffsschutz separat bewerten. |
| `redis-info` | Erfragt Redis-Serverinformationen. | Ausgabe kann Konfigurations-/Speicherhinweise enthalten; streng schützen. |

### Sichere Beispielaufrufe

```bash
nmap -sV -p 3306 --script mysql-info audit.example.test
nmap -sV -p 1433,1521,27017,6379 --script ms-sql-info,oracle-tns-version,mongodb-info,redis-info 192.0.2.10
```

### Risiken/Hinweise
Nicht jeder Dienst lauscht auf Standardports; der vereinbarte Portplan ist maßgeblich. Keine `*-brute`-Skripte einsetzen. Auch Informationsaufrufe können Alarme erzeugen oder bei Fehlkonfiguration umfangreiche Metadaten liefern; Ausgabe restriktiv behandeln.

**Dokumentation:** [NSEDoc: Datenbank-Skripte](https://nmap.org/nsedoc/categories/database.html) · [mysql-info](https://nmap.org/nsedoc/scripts/mysql-info.html) · [ms-sql-info](https://nmap.org/nsedoc/scripts/ms-sql-info.html)

---

## 8. Bekannte Schwachstellen – ausschließlich Erkennung und Triage

### Zweck
Gezielte, ausdrücklich genehmigte Indikatorprüfungen einsetzen, um priorisierte Patch-/Konfigurationsentscheidungen vorzubereiten. Diese Kategorie ist trotz defensiver Absicht am sorgfältigsten zu steuern: Sicherheitsprüfungen können Protokollsonderfälle auslösen und Fehlalarme oder Dienstbeeinträchtigungen verursachen.

### Geeignete Skripte

| Skript | Defensiver Nutzen | Hinweise |
|---|---|---|
| `vulners` | Ordnet CPE-/Versionsdaten aus `-sV` möglichen CVEs über die Vulners-API zu. | Externer API-Abgleich; Treffer sind Kandidaten, keine Bestätigung. Datenschutz/Freigabe für externe Abfrage klären. |
| `ssl-heartbleed` | Prüft gezielt auf den Heartbleed-Indikator bei TLS-Diensten. | Nur nach Freigabe und Wartungsfenster; potenziell sensible Testklasse. Kein Abruf oder Speichern fremder Speicherinhalte. |
| `smb-vuln-ms17-010` | Prüft auf den MS17-010-/EternalBlue-bezogenen Schwachstellenindikator. | Ausschließlich Erkennung; alte SMB-Systeme können fragil sein. Keine Exploit- oder Nachfolgeaktionen. |

### Sichere Beispielaufrufe

```bash
# Erst Service-/CPE-Informationen erfassen, dann nur Kandidaten triagieren
nmap -sV --script vulners audit.example.test

# Nur mit expliziter Freigabe für die konkrete Schwachstellenprüfung
nmap -sV -p 443 --script ssl-heartbleed audit.example.test
nmap -sV -p 445 --script smb-vuln-ms17-010 192.0.2.10
```

### Risiken/Hinweise
- Jeden Lauf dieser Kategorie vorab mit Systemverantwortlichen, Change-/Incident-Prozess und Rückfallkontakt abstimmen.
- Bei Alarmen, Instabilität oder unklaren Ergebnissen **sofort stoppen**, Befund sichern und nach vereinbartem Prozess eskalieren.
- Keine Skripte einsetzen, deren Beschreibung `exploit`, `brute`, `dos`, `intrusive` oder vergleichbare aktive Wirkung nennt, sofern sie nicht separat beauftragt und risikobewertet sind.
- Ein positiver Hinweis führt zu Patch-/Konfigurationsvalidierung, nicht zu weiterer Ausnutzung.

**Dokumentation:** [NSEDoc: vulners](https://nmap.org/nsedoc/scripts/vulners.html) · [ssl-heartbleed](https://nmap.org/nsedoc/scripts/ssl-heartbleed.html) · [smb-vuln-ms17-010](https://nmap.org/nsedoc/scripts/smb-vuln-ms17-010.html)

---

## 9. Nachbereitung: Befundformat und Qualitätskontrolle

Für jeden Befund mindestens erfassen:

1. Auftrag/Scope, Zeitpunkt (inkl. Zeitzone), Scanner-Version und ausgeführter Befehl.
2. Ziel, Port, Dienst- und Versionsindikator sowie vollständige relevante Skriptausgabe.
3. Einstufung als **Hinweis**, **verifiziert** oder **nicht reproduzierbar**.
4. Kontext: Exponierung, Schutzbedarf, Eigentümer, Patch-/Konfigurationsstand und mögliche Kompensationsmaßnahmen.
5. Empfohlene defensive Maßnahme, Verantwortliche, Frist sowie erneuter Kontrollnachweis.

NSE ist laut Nmap-Dokumentation für unter anderem Network Discovery, komplexere Diensterkennung und Vulnerability Detection konzipiert; Nmap weist zugleich darauf hin, dass es kein umfassender Vulnerability Scanner ist. Dieser Katalog nutzt daher nur eine kleine, nachvollziehbare Auswahl und ersetzt weder Architekturprüfung noch Patch- und Konfigurationsmanagement.

## 10. Quellen

- Nmap: [Nmap Scripting Engine (Kapitel 9)](https://nmap.org/book/nse.html) – Aufgabenfelder, Auswahl/Argumente und Nutzung von NSE.
- Nmap: [NSEDoc Reference Portal](https://nmap.org/nsedoc/) – skriptspezifische Dokumentation, Kategorien und Argumente.
- Nmap: [Download-Seite](https://nmap.org/download.html) – aktuelle offizielle Distribution, Signaturen/Hashes, Changelog- und Dokumentationsverweise. (Abruf: 26.11.2026.)
- Nmap Announce: [Nmap 7.80 / Defcon Release, 10.08.2019](https://seclists.org/nmap-announce/2019/0) – nennt u. a. 11 neue NSE-Skripte, insgesamt 598 Skripte zu diesem Zeitpunkt, und verweist auf NSEDoc. Die Ankündigung ist historischer Kontext, nicht der alleinige Nachweis für heutige Skriptstände.
- Nmap: [Movies Featuring the Nmap Security Scanner](https://nmap.org/movies/) – vom Auftrag verlangte Quelle; sie dokumentiert Nmaps Präsenz in Film/Popkultur, enthält jedoch **keine technische Audit-Anleitung** und wurde daher nicht als Grundlage für Sicherheitsbewertungen verwendet.

> **Aktualitätshinweis:** Skriptnamen, Argumente, Kategorien und Verhalten mit der lokal installierten Version prüfen (`nmap --script-help <skript>`). Die operative Freigabe und lokale Risikobewertung gehen stets vor diesem Katalog.
