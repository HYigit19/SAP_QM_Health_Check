# SAP QM Health Check

15 Prüfungen auf Schwachstellen in einem SAP-QM-System: Stammdaten, Prüflose und Meldungen. Zu jeder Prüfung gibt es die Zahl der Treffer, die Bedeutung, eine Empfehlung und die Liste der betroffenen Objekte. Gedacht als schneller Überblick vor einem Projekt, vor einer S/4HANA-Migration oder als regelmäßige Kontrolle.

Die Anwendung läuft direkt auf dem SAP-System: Ein eigener HTTP-Dienst in SAP liefert die Seite und die Daten. Es gibt keinen Zwischenserver und keine Datenkopie; gelesen wird immer der aktuelle Stand. Anmeldung und Berechtigungen kommen von SAP, der Dienst liest nur. Andere Entwicklungen braucht sie nicht.

| Ordner | Inhalt |
|---|---|
| [`web/`](web) | Die Webanwendung (`index.html`, ohne Build-Schritt) und Werkzeuge |
| [`abap/`](abap) | Die ABAP-Objekte im abapGit-Format (`abap/src`) |
| [`fiori/`](fiori) | Einrichtung der Kachel im SAP Fiori Launchpad |

## Funktionen

| Bereich | Prüfung | Einstufung |
|---|---|---|
| Stammdaten | Material mit aktiver Prüfart, aber ohne Prüfplan | Kritisch |
| Stammdaten | Prüfplan ohne Materialzuordnung | Warnung |
| Stammdaten | Prüfplan nicht allgemein freigegeben | Warnung |
| Stammdaten | Planvorgang ohne Prüfmerkmal | Warnung |
| Stammdaten | Plan verwendet ein nicht freigegebenes Stammprüfmerkmal | Kritisch |
| Stammdaten | Planmerkmal ohne Prüfmethode | Hinweis |
| Stammdaten | Qualitätsinfosatz mit abgelaufener Freigabe | Warnung |
| Prüflose | Prüflos nur eröffnet, nicht freigegeben | Kritisch |
| Prüflose | Prüflos ohne Verwendungsentscheid, älter als die gewählte Grenze | Warnung |
| Prüflose | Verwendungsentscheid getroffen, Bestand noch nicht vollständig gebucht | Warnung |
| Prüflose | Qualitätsprüfbestand ohne offenes Prüflos | Warnung |
| Meldungen | Offene Qualitätsmeldung mit überschrittenem Wunschtermin | Warnung |
| Meldungen | Offene Qualitätsmeldung, älter als die gewählte Grenze | Hinweis |
| Meldungen | Überfällige Maßnahme | Kritisch |
| Meldungen | Abgeschlossene Qualitätsmeldung ohne Fehlerposition | Hinweis |

Filter nach Werk, die Altersgrenze ist wählbar (14 bis 365 Tage). Die Zusammenfassung und jede Trefferliste lassen sich als CSV speichern. Meldungen sind nur Qualitätsmeldungen (Meldungstyp 02), keine Instandhaltungs- und Servicemeldungen. Stornierte Prüflose bleiben außen vor.

Die Prüfungen stehen als Liste `CHECKS` in `web/index.html`: Jede ist eine Abfrage mit Titel, Bedeutung und Empfehlung. Eine weitere Prüfung ist ein weiterer Eintrag dort.

## Aufbau in SAP

| Objekt | Zweck |
|---|---|
| `ZCL_QM_CHECK_API` | HTTP-Dienst: liefert die Seite und beantwortet Abfragen |
| `ZCL_QM_CHECK_UI` | Die Seite, erzeugt aus `web/index.html` |
| `ZQM_CHECK` | Programm und Transaktion: öffnet die Anwendung im SAP GUI, angemeldet über das SAP-Anmeldeticket |

Einrichten:

1. Beide Klassen und das Programm ins System holen (abapGit oder in Eclipse anlegen und Quelltext einfügen) und aktivieren.
2. In SICF unter `/default_host/sap/bc` einen Dienst `zqm_check` anlegen, als Handler `ZCL_QM_CHECK_API` eintragen, Dienst aktivieren.
3. In SE93 die Transaktion `ZQM_CHECK` als Reporttransaktion zum Programm `ZQM_CHECK` anlegen.
4. Öffnen, auf einem von zwei Wegen:
   - **Im SAP GUI:** Transaktion `ZQM_CHECK` starten. Die Seite erscheint im SAP-GUI-Fenster, ohne weitere Anmeldung.
   - **Im Browser:** `http(s)://<SAP-Host>:<Port>/sap/bc/zqm_check/?sap-client=<Mandant>` öffnen und mit SAP-Benutzer und Kennwort anmelden.

**Stand:** Am 30.12.2026 im Testsystem (S4H, Mandant 500) eingespielt und über die Transaktion `ZQM_CHECK` im SAP GUI getestet: Alle 15 Prüfungen laufen über den eigenen Dienst `/sap/bc/zqm_check` und liefern dieselben Trefferzahlen wie in der früheren Fassung, die gegen unabhängige SQL-Abfragen verglichen wurde. Detailtabelle und die Übergabe „In QM Dashboards öffnen“ funktionieren. Nicht getestet: die Anmeldung im Browser mit Kennwort, das Speichern als CSV im SAP-GUI-Fenster und Benutzer mit weniger Berechtigungen.

Sicherheit: Der Dienst liest nur. Er lässt nur die Tabellen zu, die diese Anwendung auswertet (QMAT, MAPL, TQ32, PLKO, PLPO, PLMK, QPMK, QINF, QALS, JEST, MARD, QMEL, QMSM, QMFE, TQ80), prüft je Tabelle die Anzeigeberechtigung (wie SE16), prüft jeden Tabellen- und Feldnamen gegen das Dictionary und begrenzt das Ergebnis auf höchstens 5.000 Zeilen.

Läuft auf demselben System auch [SAP_QM_Dashboards](https://github.com/HYigit19/SAP_QM_Dashboards), zeigt die Anwendung zusätzlich den Knopf „In QM Dashboards öffnen“: Er übergibt die Abfrage an den Abfrage-Baukasten dort. Ohne die Dashboards fehlt nur dieser Knopf.

## Entwickeln ohne SAP

```
cd web
node werkzeuge/demo-server.mjs
```

Dann `http://localhost:8090/` öffnen. Der Demo-Server liefert dieselbe Schnittstelle mit erfundenen Beispieldaten.

Nach einer Änderung an `web/index.html`:

```
cd web
node werkzeuge/abap-seite-erzeugen.mjs
```

Das erzeugt `abap/src/zcl_qm_check_ui.clas.abap` neu; die Klasse danach in SAP aktivieren.
