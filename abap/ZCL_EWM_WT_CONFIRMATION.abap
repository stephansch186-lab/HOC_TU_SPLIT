*" ZCL_EWM_WT_CONFIRMATION - Delta: nur neue/geaenderte Teile, alles andere bleibt unveraendert
*"
*" NEU  PUBLIC SECTION  CANCEL_WAREHOUSE_TASKS (z. B. unter CONFIRM_TRANSPORTATION_UNIT)
*" NEU  Implementierung CANCEL_WAREHOUSE_TASKS

CLASS zcl_ewm_wt_confirmation DEFINITION.

  PUBLIC SECTION.

    METHODS cancel_warehouse_tasks
      IMPORTING
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int
        !commit_work     TYPE zewm_commit_work DEFAULT abap_false
        !log             TYPE REF TO /scwm/cl_log OPTIONAL
      RETURNING
        VALUE(result)    TYPE i
      RAISING
        zcx_ewm_warehouse_task.

ENDCLASS.


CLASS zcl_ewm_wt_confirmation IMPLEMENTATION.

  METHOD cancel_warehouse_tasks.

*   Data definitions
*   .no inline declaration possible here: CALL FUNCTION does not support DATA( ) in IMPORTING
    DATA messages TYPE bapirettab.
    DATA severity TYPE bapi_mtype.

*   PREPARE Application log (same as CONFIRM_TRANSPORTATION_UNIT)
    me->log_handler->set_active_log( log = COND #( WHEN log IS BOUND THEN log
                                                   ELSE log_handler->create_log( as_local = abap_true ) ) ).

*   CHECK Nothing to cancel
    IF warehouse_tasks IS INITIAL.
      RETURN.
    ENDIF.

*   PREPARE Number of WTs (used for messages and result)
    DATA(total) = lines( warehouse_tasks ).

*   EXEC Standard cancellation for ALL WTs in one call - all or nothing
*   .commit is NOT done by the FM - COMMIT / ROLLBACK is controlled here
    CALL FUNCTION '/SCWM/TO_CANCEL'
      EXPORTING
        iv_lgnum       = me->whno
        iv_update_task = abap_true
        iv_commit_work = abap_false
        it_cancl       = VALUE /scwm/tt_cancl( FOR warehouse_task IN warehouse_tasks
                                               ( tanum = warehouse_task-tanum ) )
      IMPORTING
        et_bapiret     = messages
        ev_severity    = severity.

*   TRANSFER All FM messages (success and error) into the active application log
    me->log_handler->add_messages( messages = messages ).

*   CHECK Cancellation failed for at least one WT -> nothing is posted
*   .THROW_IF_HAS_FAILED raises with the first error message of the FM (same as confirmation)
    TRY.
        me->throw_if_has_failed( messages = messages
                                 severity = severity ).
      CATCH zcx_ewm_warehouse_task INTO DATA(cancellation_failed).
*       .we own the LUW - discard all registered cancellations
*       .caller owns the LUW - caller has to roll back (e.g. ZCL_EWM_WMM_M_TU->ABORT)
        IF commit_work = abap_true.
          ROLLBACK WORK.
          /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
        ENDIF.
        RAISE EXCEPTION cancellation_failed.
    ENDTRY.

*   SAVE All cancellations together (only if we own the LUW)
    IF commit_work = abap_true.
      COMMIT WORK AND WAIT.

*     .AND WAIT sets sy-subrc: <> 0 = update task terminated (SM13) -> V1 rolled back, nothing cancelled
*     .save it before CLEANUP overwrites sy-subrc
      DATA(update_terminated) = xsdbool( sy-subrc <> 0 ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).

*     RAISE Update terminated - ZEWM_WAREHOUSE_TASK 014
      IF update_terminated = abap_true.
        MESSAGE e014(zewm_warehouse_task) WITH total INTO DATA(update_failed) ##NEEDED.
        RAISE EXCEPTION TYPE zcx_ewm_warehouse_task
          USING MESSAGE.
      ENDIF.
    ENDIF.

*   SAVE Application Log (same as CONFIRM_TRANSPORTATION_UNIT)
    me->save_log_if_local( warehouse_task = SWITCH #( total WHEN 1 THEN warehouse_tasks[ 1 ] )
                           commit_work    = commit_work ).

*   RESULT All WTs were cancelled
    result = total.

  ENDMETHOD.

ENDCLASS.
