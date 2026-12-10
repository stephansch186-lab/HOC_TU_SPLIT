# TE-Split im Lagermonitor: Storno der offenen Lade-Lageraufgaben

Ablauf: `/SCWM/MON` → FuBa `Z_EWM_WMM_M_SPLIT` → `ZCL_EWM_WMM_M_TU->SPLIT_BY_LOADED_HUS`
→ `ZCL_EWM_TU_LOAD->CANCEL_OPEN_WHSE_TASKS` → `ZCL_EWM_WT_CONFIRMATION->CANCEL_WAREHOUSE_TASKS` → `/SCWM/TO_CANCEL`.

Storno nach dem Prinzip **alle oder keine**: ein einziger Aufruf von `/SCWM/TO_CANCEL` für alle Lageraufgaben.
Scheitert eine, wird nichts storniert und der Split abgebrochen (Pop-up mit Log).

Der Code ist **nicht** im System aktiviert und nicht getestet.

Je Klasse gibt es eine Datei mit Definition und Implementierung. Die Dateien enthalten nur die neuen bzw. geänderten Teile
(Delta), der Kopf jeder Datei sagt, was neu ist, was ersetzt und was geändert wird. Alles andere in der Klasse bleibt.

## Was du gegenüber deinem Systemstand ändern musst (in dieser Reihenfolge aktivieren)

| # | Objekt | Aktion | Datei |
|---|---|---|---|
| 1 | SE91 `ZEWM_WAREHOUSE_TASK` | Nachrichten **014–017** anlegen (013 nicht mehr nötig) | `../ZEWM_WAREHOUSE_TASK_Nachrichten_014-017.xlsx` |
| 2 | `ZCL_EWM_WT_CONFIRMATION` | **neue** Public-Methode `CANCEL_WAREHOUSE_TASKS` (Definition + Implementierung) | `ZCL_EWM_WT_CONFIRMATION.abap` |
| 3 | `ZCL_EWM_TU_LOAD` | Implementierung `CANCEL_OPEN_WHSE_TASKS` **komplett ersetzen** | `ZCL_EWM_TU_LOAD.abap` |
| 4a | `ZCL_EWM_WMM_M_TU` | **neue** Protected-Methoden `HAS_DIRECT_DLV_ASSIGNMENT`, `ADD_SYMSG_TO_LOG` | `ZCL_EWM_WMM_M_TU.abap` |
| 4b | `ZCL_EWM_WMM_M_TU` | Implementierung `SPLIT_BY_LOADED_HUS` **komplett ersetzen** | `ZCL_EWM_WMM_M_TU.abap` |
| 4c | `ZCL_EWM_WMM_M_TU` | Implementierung `ABORT`: **eine Zeile** ändern (`add_exception`) | `ZCL_EWM_WMM_M_TU.abap` |
| 5 | FuBa `Z_EWM_WMM_M_SPLIT` | s056 → **s057**, veralteten Kommentar entfernen | `Z_EWM_WMM_M_SPLIT.abap` |

### Zu 1: Nachrichten `ZEWM_WAREHOUSE_TASK`

| Nr. | Typ | Text (DE) | verwendet in |
|---|---|---|---|
| 014 | E | `Verbuchung Storno abgebrochen: &1 Lageraufgaben nicht storniert (SM13)` | `CANCEL_WAREHOUSE_TASKS` |
| 015 | E | `TE &1 ist nicht am Tor angedockt, Lade-Lageraufgaben nicht stornierbar` | `CANCEL_OPEN_WHSE_TASKS` |
| 016 | S | `&1 Lade-Lageraufgaben zu TE &2 storniert` | `SPLIT_BY_LOADED_HUS` |
| 017 | E | `TE &1 hat keine direkt zugeordneten Auslieferungen, Split nicht möglich` | `SPLIT_BY_LOADED_HUS` |

Übersetzungen EN/FR/ES/PL/RO stehen in der XLSX (Blatt `SE63-Liste` zum Abhaken).
Bereits vorhanden und unverändert genutzt: `zewm_sr` 001, `zewm_wmm_methods` 001 und 057.

### Zu 2: `ZCL_EWM_WT_CONFIRMATION`

- Definition in die **PUBLIC SECTION** (z. B. direkt unter `CONFIRM_TRANSPORTATION_UNIT`).
- Implementierung neu. Benutzt die vorhandenen Methoden `throw_if_has_failed`, `save_log_if_local` und `log_handler->add_messages`.

### Zu 3: `ZCL_EWM_TU_LOAD`

- Nur die Implementierung ersetzen. Die Definition von `CANCEL_OPEN_WHSE_TASKS` bleibt die Kopie von `CONFIRM_OPEN_WHSE_TASKS`
  (`transportation_unit`, `log`, `commit_work`, `RETURNING result`, `RAISING zcx_ewm_sr`).
- Neu gegenüber deiner Kopie: Aufruf `cancel_warehouse_tasks` statt `confirm_transportation_unit`,
  nicht angedockt → E015 statt stillem `RETURN`, `result` kommt aus dem Service.

### Zu 4: `ZCL_EWM_WMM_M_TU`

- `HAS_DIRECT_DLV_ASSIGNMENT` und `ADD_SYMSG_TO_LOG` in die **PROTECTED SECTION**.
- `SPLIT_BY_LOADED_HUS`: Ablauf neu
  1. TE **ohne** Sperre lesen, abgefahren / kein aktives Tor → nichts tun
  2. direkte Auslieferungszuordnung prüfen (nur lesen) → keine: E017, kein Storno
  3. Log anlegen
  4. Sperrprüfung: sperren und sofort wieder entsperren → gesperrt: Abbruch, nichts storniert
  5. Storno (eigene LUW, Commit) → Fehler: `ABORT` (Rollback, Pop-up, `ZCX_EWM_WMM`)
  6. S016 ins Log
  7. Puffer leeren, TE **mit** Sperre neu lesen, Zuordnungen neu lesen → keine mehr: E017 über `ABORT`
  8. Zuordnung je Auslieferung lösen, sichern, entsperren
  9. S057 ins Log, `save_and_display_log`
- `ABORT`: nur die Zeile mit `add_exception` ändert sich:
  ```abap
  me->log_handler->add_exception( exception = COND #( WHEN action_failed IS BOUND THEN action_failed
                                                      ELSE exception ) ).
  ```
  Bisher landete bei `use_symsg = abap_true` die Fehlermeldung nicht im Log.

## Vor dem Aktivieren prüfen

1. **`/SCWM/TO_CANCEL` in SE37:** Parameter `IV_LGNUM`, `IV_UPDATE_TASK`, `IV_COMMIT_WORK`, `IT_CANCL` (`/SCWM/TT_CANCL`), `ET_BAPIRET`, `EV_SEVERITY`.
   Die Schnittstelle ist nicht gegen euer System geprüft.
2. **Typ von `result`** in `CANCEL_OPEN_WHSE_TASKS`: Der Service liefert `i`. Passt zu einem numerischen Typ wie `/SCWM/DE_EX_TU_HU_COUNTER`.
3. **`get_active_whse_tasks`** liefert Zeilen, die per `CORRESPONDING #` in `/SCWM/TT_ORDIM_O_INT` passen (Feld `tanum`). So wie bisher beim Bestätigen.

## Verhalten im Monitor (Testfälle)

| Fall | Erwartung |
|---|---|
| TE schon abgefahren / kein aktives Tor | nichts passiert, Statusmeldung s057 (war schon vorher so) |
| keine direkt zugeordnete Auslieferung | nichts storniert, kein Split, E017 in der Statusleiste |
| TE woanders gesperrt | nichts storniert, Pop-up, Fehler |
| TE laut `is_tu_docked_at_door` nicht angedockt | nichts storniert, Pop-up, E015 |
| eine Lageraufgabe nicht stornierbar (z. B. am RF geöffnet) | **keine** storniert, Pop-up mit Standardfehler; in `/SCWM/ORDIM_O` prüfen, dass alle noch offen sind |
| Verbuchungsabbruch (SM13) | nichts storniert, Pop-up, E014 |
| Storno OK, Split scheitert | Storno bleibt gebucht, Pop-up (mit S016), Fehler |
| Storno OK, Split OK | Pop-up mit S016 + S057, danach s057 in der Statusleiste |
| keine offenen Lageraufgaben, Split OK | kein Pop-up, s057 |

Zusätzlich testen:
- Berechtigung mit der echten Leitstandsrolle (STAUTHTRACE). Der Z-Code prüft keine, wie bisher bei `LOAD`.
- Prozessregel: physisch verladene HUs werden **vor** dem Split am RF quittiert, sonst wird ihre Lageraufgabe storniert.
- Im Debugger ansehen, was `ET_BAPIRET` bei erfolgreichem Storno enthält.
