*" ZCL_EWM_TU_LOAD - Delta: nur neue/geaenderte Teile, alles andere bleibt unveraendert
*"
*" Definition CANCEL_OPEN_WHSE_TASKS bleibt (Kopie von CONFIRM_OPEN_WHSE_TASKS:
*" TRANSPORTATION_UNIT, LOG, COMMIT_WORK, RETURNING RESULT, RAISING ZCX_EWM_SR)
*" ERSETZEN  Implementierung CANCEL_OPEN_WHSE_TASKS komplett

CLASS zcl_ewm_tu_load IMPLEMENTATION.

  METHOD cancel_open_whse_tasks.

*   PREPARE Application log
    me->log_handler->set_active_log( log = COND #( WHEN log IS BOUND THEN log
                                                   ELSE log_handler->create_log( as_local = abap_true ) ) ).

*   CHECK Transportation Unit docked at door?
*   .not docked -> abort instead of silently skipping: the caller (split) must not continue with open WTs
*   .log is saved BEFORE the message is set, so sy-msg is not overwritten
    IF ( me->is_tu_docked_at_door( transportation_unit = transportation_unit ) = abap_false ).
      me->save_log_if_local( transportation_unit = transportation_unit
                             commit_work         = commit_work ).
      MESSAGE e015(zewm_warehouse_task) WITH transportation_unit->get_num_ext( )-tu_num_ext
        INTO DATA(not_docked) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_sr
        USING MESSAGE.
    ENDIF.

*   GET Already created active loading Warehouse Tasks for this Transportation Unit
*   .only open loading WTs that go to the current active door
    DATA(warehouse_tasks) = me->get_active_whse_tasks( transportation_unit = transportation_unit ).

*   EXEC Warehouse Task cancellation - all or nothing
*   .result = number of cancelled WTs (= all open WTs of the TU)
    TRY.
        result = me->wt_conf_srv->cancel_warehouse_tasks( warehouse_tasks = CORRESPONDING #( warehouse_tasks )
                                                          commit_work     = commit_work
                                                          log             = me->log_handler->get_active_log( ) ).
      CATCH zcx_ewm_warehouse_task INTO DATA(cancellation_failed).
*       .cancellation failed - no WT was cancelled -> save log and propagate to the caller
        me->save_log_if_local( transportation_unit = transportation_unit
                               commit_work         = commit_work ).
        RAISE EXCEPTION TYPE zcx_ewm_sr
          EXPORTING
            previous = cancellation_failed.
    ENDTRY.

*   SAVE Application Log
    me->save_log_if_local( transportation_unit = transportation_unit
                           commit_work         = commit_work ).

  ENDMETHOD.

ENDCLASS.
