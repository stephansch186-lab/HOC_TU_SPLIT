# TE-Split im Lagermonitor: Storno der offenen Lade-Lageraufgaben

Ablauf: `/SCWM/MON` → FuBa `Z_EWM_WMM_M_SPLIT` → `ZCL_EWM_WMM_M_TU->SPLIT_BY_LOADED_HUS`
→ `ZCL_EWM_TU_LOAD->CANCEL_OPEN_WHSE_TASKS` → `ZCL_EWM_WT_CONFIRMATION->CANCEL_WAREHOUSE_TASKS` → `/SCWM/TO_CANCEL`.

Storno nach dem Prinzip **alle oder keine**: ein einziger Aufruf von `/SCWM/TO_CANCEL` für alle Lageraufgaben.
Scheitert eine, wird nichts storniert und der Split abgebrochen (Pop-up mit Log).

## Dateien

Die `.abap`-Dateien sind die **kompletten Klassen bzw. der komplette FuBa im Zielstand**:
die im Chat eingefügten Quelltexte plus die Änderungen unten.

**Das ist nicht automatisch euer Systemstand.** Hat seit dem Einfügen jemand an einer Klasse gearbeitet,
fehlen dessen Änderungen hier. Vor dem Einspielen mit dem Systemstand vergleichen, nicht blind 1:1 überschreiben.

| Datei | Objekt |
|---|---|
| `ZCL_EWM_WT_CONFIRMATION.abap` | Service für Lageraufgaben (Quittieren, jetzt auch Stornieren) |
| `ZCL_EWM_TU_LOAD.abap` | Laden/Storno je TE |
| `ZCL_EWM_WMM_M_TU.abap` | Monitor-Methoden zur TE |
| `Z_EWM_WMM_M_SPLIT.abap` | Monitor-FuBa Split |
| `../ZEWM_WAREHOUSE_TASK_Nachrichten_014-017.xlsx` | Nachrichtentexte DE/EN/FR/ES/PL/RO |

Geänderte Stellen sind in der Implementierung mit `CHANGED` kommentiert, wo nur einzelne Zeilen anders sind.

## Was sich gegenüber dem Ursprungsstand ändert

| # | Objekt | Methode | Aktion |
|---|---|---|---|
| 1 | SE91 `ZEWM_WAREHOUSE_TASK` | – | Nachrichten **014–017** anlegen |
| 2 | `ZCL_EWM_WT_CONFIRMATION` | `CANCEL_WAREHOUSE_TASKS` | **neu**, public |
| 3 | `ZCL_EWM_TU_LOAD` | `CANCEL_WAREHOUSE_TASKS` | **löschen**, falls noch vorhanden (gehört in `ZCL_EWM_WT_CONFIRMATION`) |
| 4 | `ZCL_EWM_TU_LOAD` | `CANCEL_OPEN_WHSE_TASKS` | **neu**, public, Signatur wie `CONFIRM_OPEN_WHSE_TASKS` |
| 5 | `ZCL_EWM_TU_LOAD` | `GET_ACTIVE_WHSE_TASKS` | **geändert**: wirft bei leerem Ergebnis keine Exception mehr |
| 6 | `ZCL_EWM_TU_LOAD` | `CONFIRM_OPEN_WHSE_TASKS` | **geändert**: die Leer-Prüfung mit e017(zewm_sr) steht jetzt hier (1:1 verschoben, LOAD verhält sich wie bisher) |
| 7 | `ZCL_EWM_WMM_M_TU` | `HAS_DIRECT_DLV_ASSIGNMENT`, `ADD_SYMSG_TO_LOG`, `IS_SPLIT_RELEVANT`, `CHECK_DIRECT_DLV_ASSIGNMENT`, `CANCEL_LOADING_WHSE_TASKS`, `REMOVE_DIRECT_DLV_ASSIGNMENTS` | **neu**, protected |
| 8 | `ZCL_EWM_WMM_M_TU` | `SPLIT_BY_LOADED_HUS` | **ersetzt** (auf Hilfsmethoden aufgeteilt, siehe Code Pal unten) |
| 9 | `ZCL_EWM_WMM_M_TU` | `ABORT` | **eine Zeile** geändert (`add_exception`) |
| 10 | FuBa `Z_EWM_WMM_M_SPLIT` | – | s056 → **s057**, veralteten Kommentar entfernt |

Reihenfolge beim Aktivieren: 1 → `ZCL_EWM_WT_CONFIRMATION` → `ZCL_EWM_TU_LOAD` → `ZCL_EWM_WMM_M_TU` → FuBa.

### Nachrichten `ZEWM_WAREHOUSE_TASK`

| Nr. | Typ | Text (DE) | verwendet in |
|---|---|---|---|
| 014 | E | `Verbuchung Storno abgebrochen: &1 Lageraufgaben nicht storniert (SM13)` | `CANCEL_WAREHOUSE_TASKS` |
| 015 | E | `TE &1 ist nicht am Tor angedockt, Lade-Lageraufgaben nicht stornierbar` | `CANCEL_OPEN_WHSE_TASKS` |
| 016 | S | `&1 Lade-Lageraufgaben zu TE &2 storniert` | `SPLIT_BY_LOADED_HUS` |
| 017 | E | `TE &1 hat keine direkt zugeordneten Auslieferungen, Split nicht möglich` | `SPLIT_BY_LOADED_HUS` |

Bereits vorhanden und unverändert genutzt: `zewm_sr` 001 und 017, `zewm_wmm_methods` 001 und 057.

### Ablauf `SPLIT_BY_LOADED_HUS`

1. TE **ohne** Sperre lesen; abgefahren oder kein aktives Tor → nichts tun (`IS_SPLIT_RELEVANT`)
2. direkte Auslieferungszuordnung prüfen (nur lesen); keine → E017, kein Storno (`CHECK_DIRECT_DLV_ASSIGNMENT`)
3. Log anlegen
4. Sperrprüfung: sperren und sofort wieder entsperren; gesperrt → Abbruch, nichts storniert
5. Storno (eigene LUW, Commit); Fehler → `ABORT` (Rollback, Pop-up, `ZCX_EWM_WMM`); keine offenen Lade-Lageraufgaben → nichts storniert, weiter; S016 ins Log, wenn storniert wurde (`CANCEL_LOADING_WHSE_TASKS`)
6. Puffer leeren, TE **mit** Sperre neu lesen
7. Zuordnungen neu lesen; keine mehr → E017 über `ABORT`; Zuordnung je Auslieferung lösen, sichern, entsperren (`REMOVE_DIRECT_DLV_ASSIGNMENTS`)
8. S057 ins Log, `save_and_display_log`

### Code Pal

`SPLIT_BY_LOADED_HUS` war in einem Stück zu groß für die Prüfungen *Number of executable statements* (< 40) und
*Cyclomatic complexity* (< 12). Deshalb ist der Ablauf auf die Hilfsmethoden oben verteilt; das Verhalten ist unverändert.
Alle neuen und geänderten Methoden bleiben unter beiden Grenzen, auch wenn man jede Anweisung inkl. `ENDIF`/`ENDTRY` zählt
(größte: `CANCEL_WAREHOUSE_TASKS` mit 29 Anweisungen).

## Vor dem Aktivieren prüfen

1. **`/SCWM/TO_CANCEL` in SE37:** Parameter `IV_LGNUM`, `IV_UPDATE_TASK`, `IV_COMMIT_WORK`, `IT_CANCL` (`/SCWM/TT_CANCL`), `ET_BAPIRET`, `EV_SEVERITY`.
   Die normale Syntaxprüfung prüft die Parameter eines FuBa-Aufrufs nicht; die erweiterte Programmprüfung (SLIN) schon.
2. **`CANCEL_OPEN_WHSE_TASKS`:** Gibt es die Methode im System schon mit anderer Signatur, an die Datei angleichen.

## Verhalten im Monitor (Testfälle)

| Fall | Erwartung |
|---|---|
| TE schon abgefahren / kein aktives Tor | nichts passiert (wie bisher), Statusmeldung s057 (bisher s056, siehe Änderung 10) |
| keine direkt zugeordnete Auslieferung | nichts storniert, kein Split, E017 in der Statusleiste |
| TE woanders gesperrt | nichts storniert, Pop-up, Fehler |
| Tor zwischen Prüfung und Storno weggefallen (nur bei Parallelbearbeitung) | nichts storniert, Pop-up, E015 |
| keine offenen Lade-Lageraufgaben (alle schon quittiert) | nichts storniert, Split läuft, s057 |
| eine Lageraufgabe nicht stornierbar (z. B. am RF geöffnet) | **keine** storniert, Pop-up mit Standardfehler; in `/SCWM/ORDIM_O` prüfen, dass alle noch offen sind |
| Verbuchungsabbruch (SM13) | nichts storniert, Pop-up, E014 |
| Storno OK, Split scheitert | Storno bleibt gebucht, Pop-up (mit S016), Fehler |
| Storno OK, Split OK | Pop-up mit S016 + S057, danach s057 in der Statusleiste |
| **LOAD** ohne offene Lade-Lageraufgaben | wie bisher: Abbruch mit e017(zewm_sr) |

Zusätzlich testen:
- Berechtigung mit der echten Leitstandsrolle (STAUTHTRACE). Der Z-Code prüft keine, wie bisher bei `LOAD`.
- Prozessregel: physisch verladene HUs werden **vor** dem Split am RF quittiert, sonst wird ihre Lageraufgabe storniert.
- Im Debugger ansehen, was `ET_BAPIRET` bei erfolgreichem Storno enthält.

## Nebenbefund (nicht geändert)

`CONFIRM_OPEN_WHSE_TASKS` vergleicht `is_tu_docked_at_door( ) = abap_false`. Die Methode liefert aber eine Struktur und wirft
`ZCX_EWM_SR`, wenn die TE an keinem Tor steht. Der Zweig „nichts zu tun“ wird deshalb nie erreicht; stattdessen kommt e005 aus
`ZCL_EWM_TU_DOOR`. Für `LOAD` ändert sich dadurch nichts, der Code ist nur irreführend.
