# Kachel im SAP Fiori Launchpad

So hängt man QM Health Check als Kachel ins Launchpad. Die Kachel öffnet den HTTP-Dienst `/sap/bc/zqm_check/` aus dem Ordner [`abap/`](../abap).

Voraussetzung: Die Klassen sind aktiv und der Dienst `zqm_check` ist in SICF angelegt (siehe [README im Hauptordner](../README.md)).

## Stand im Testsystem (S4H, Mandant 500)

Angelegt, als lokale Objekte:

- Technischer Katalog `ZQM_CHECK_TC` mit der URL-App `InspectionLot-showHealthCheck`, Ziel `/sap/bc/zqm_check/`, Kachel „QM Health Check“ mit Untertitel „Schwachstellen in SAP QM finden“.
- Business-Katalog `ZQM_CHECK_BC` mit dem Verweis auf diese Kachel.

Der Dienst `/sap/bc/zqm_check` ist seit dem 30.12.2026 angelegt und aktiv; über die Transaktion ist die Anwendung getestet.

Noch offen:

- Die Rolle, über die Benutzer den Katalog sehen (PFCG). Dem Testbenutzer fehlt die Berechtigung für PFCG. Die Kachel selbst ist deshalb noch nicht im Launchpad geöffnet worden.

## 1. Technischer Katalog

Transaktion `/UI2/FLPAM` (SAP Fiori Launchpad Application Manager), „New Standard Catalog“.

| Feld | Wert |
|---|---|
| Technical Catalog ID | `ZQM_CHECK_TC` |
| Title | `QM Health Check` |
| Paket | `$TMP` (Local Object) oder ein eigenes Paket mit Transport |

Im Katalog „Add App“ → „URL App“:

| Feld | Wert |
|---|---|
| Semantic Object | `InspectionLot` |
| Action | `showHealthCheck` |
| Target URL | `/sap/bc/zqm_check/` |
| System Alias | leer (die URL gilt für das System, auf dem das Launchpad läuft) |
| Target Application Title | `QM Health Check` |
| Desktop / Tablet | an |
| Phone | aus |

Register „Tiles“ (die Kachel wird automatisch angelegt): Typ Static, Titel `QM Health Check`, Untertitel `Schwachstellen in SAP QM finden`. Speichern.

## 2. Fachkatalog

Transaktion `/UI2/FLPCM_CONF` (Launchpad Content Manager, mandantenübergreifend), „Create“: Katalog `ZQM_CHECK_BC`, Titel `QM Health Check`, Paket `$TMP` oder ein eigenes Paket.

Katalog markieren → „Add Tiles/Target Mappings“ → „Add Tiles/TMs to Selected Catalog“, nach `showHealthCheck` suchen, Zeile markieren, „Add Tile/TM Reference“.

Die mandantenabhängige Variante `/UI2/FLPCM_CUST` verlangt einen Customizing-Auftrag.

## 3. Rolle

Transaktion `PFCG`, braucht die entsprechende Berechtigung.

1. Rolle anlegen, zum Beispiel `ZQM_CHECK`.
2. Register „Menü“ → Einfügen → „SAP Fiori Launchpad“ → „Launchpad-Katalog“ → `ZQM_CHECK_BC`.
3. Register „Benutzer“: Benutzer eintragen, Benutzerabgleich ausführen.

Danach steht die Kachel im App Finder des Launchpads. Die Rolle regelt nur, wer die Kachel sieht. Was ein Benutzer lesen darf, prüft der Dienst je Tabelle über die Anzeigeberechtigung (wie SE16).

## Prüfen

1. `/UI2/FLP` starten.
2. Nach „QM Health Check“ suchen oder den App Finder öffnen.
3. Kachel anklicken: Die Anwendung muss ohne weitere Anmeldung erscheinen.
