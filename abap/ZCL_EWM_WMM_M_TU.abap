*" ZCL_EWM_WMM_M_TU - Delta: nur neue/geaenderte Teile, alles andere bleibt unveraendert
*"
*" NEU       PROTECTED SECTION  HAS_DIRECT_DLV_ASSIGNMENT, ADD_SYMSG_TO_LOG
*" NEU       Implementierung    HAS_DIRECT_DLV_ASSIGNMENT, ADD_SYMSG_TO_LOG
*" ERSETZEN  Implementierung    SPLIT_BY_LOADED_HUS komplett
*" AENDERN   Implementierung    ABORT - nur die Zeile mit ADD_EXCEPTION

CLASS zcl_ewm_wmm_m_tu DEFINITION.

  PROTECTED SECTION.

    METHODS has_direct_dlv_assignment
      IMPORTING
        !tu_key       TYPE zewm_s_sr_tu_num_ext
      RETURNING
        VALUE(result) TYPE abap_bool
      RAISING
        /scwm/cx_sr_error .
    METHODS add_symsg_to_log .

ENDCLASS.


CLASS zcl_ewm_wmm_m_tu IMPLEMENTATION.

  METHOD has_direct_dlv_assignment.

*   READ All delivery assignments of the TU (read only, no lock)
    DATA(bo_tu) = /scwm/cl_sr_bom=>get_instance( )->get_bo_tu_by_key( is_tu_sr_act_num = CORRESPONDING #( tu_key ) ).
    bo_tu->get_tu_dlv( IMPORTING et_bo_tu_dlv = DATA(tu_deliveries) ).

*   CHECK At least one direct assignment of an outbound delivery order
    result = xsdbool( line_exists( tu_deliveries[ doccat = wmegc_doccat_pdo ] ) ).

  ENDMETHOD.


  METHOD add_symsg_to_log.

*   TRANSFER Current system message (sy-msg*) into the active application log
    me->log_handler->add_messages( messages = VALUE #( ( type       = sy-msgty
                                                         id         = sy-msgid
                                                         number     = sy-msgno
                                                         message_v1 = sy-msgv1
                                                         message_v2 = sy-msgv2
                                                         message_v3 = sy-msgv3
                                                         message_v4 = sy-msgv4 ) ) ).

  ENDMETHOD.


  METHOD split_by_loaded_hus.

*   CLEANUP EWM buffers
    IF cleanup = abap_true.
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ Transportation Unit WITHOUT lock - only for the pre-checks
*   .the WT cancellation commits and resets the EWM buffers (incl. the BO instance),
*   .therefore the TU is locked for the split only after the cancellation
    result = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET External TU number once - the BO instance is not reliable after the cleanup
    DATA(tu_num_ext) = result->get_num_ext( )-tu_num_ext.

*   CHECK TU already departed from door -> nothing to do
    IF me->tu_check->is_departed_from_door( tu = result ) = abap_true.
      RETURN.
    ENDIF.

*   CHECK TU is docked at a door -> otherwise nothing to do
    TRY.
        me->tu_door->get_active_door( tu = result ).
      CATCH zcx_ewm_sr.
        RETURN.
    ENDTRY.

*   CHECK Direct delivery assignment exists (read only) - BEFORE the irreversible cancellation
*   .no direct assignment -> nothing to split -> no cancellation either
    TRY.
        DATA(has_direct_dlv) = me->has_direct_dlv_assignment( tu_key = tu_key ).
      CATCH /scwm/cx_sr_error.
        MESSAGE e001(zewm_sr) WITH tu_key-tu_num INTO DATA(dlv_read_failed) ##NEEDED.
        RAISE EXCEPTION TYPE zcx_ewm_wmm
          USING MESSAGE.
    ENDTRY.
    IF has_direct_dlv = abap_false.
      MESSAGE e017(zewm_warehouse_task) WITH tu_num_ext INTO DATA(no_direct_dlv) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

*   PREPARE Application log (local -> saved and displayed as popup at the end or in ABORT)
    DATA(log) = me->log_handler->create_log( as_local = abap_true ).
    me->log_handler->set_active_log( log = log ).
    me->log_handler->set_subobject( subobject = wmegc_apl_subob_whs_task ).
    me->log_handler->set_external_id( id = me->get_tu_log_id( transportation_unit = result ) ).

*   CHECK TU lock BEFORE the irreversible cancellation
*   .TU locked by someone else -> READ_AND_LOCK aborts via ABORT (popup + ZCX_EWM_WMM), nothing cancelled
*   .the lock is released again: the cancellation commit + cleanup would discard it anyway
    DATA(lock_check) = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.
    me->tu_action->unlock( tu = lock_check ).

*   CANCEL All open loading Warehouse Tasks of this TU - all or nothing
*   .if one WT fails, no WT is cancelled and the split is aborted
*   .ABORT = rollback + cleanup + exception into log + log popup + raise ZCX_EWM_WMM
    DATA(tu_loading) = zcl_ewm_tu_load=>get_instance( whno = me->whno ).
    TRY.
        DATA(cancelled_count) = tu_loading->cancel_open_whse_tasks( transportation_unit = result
                                                                    log                 = log
                                                                    commit_work         = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(cancellation_failed).
        me->abort( exception = cancellation_failed ).
    ENDTRY.

*   LOG Number of cancelled WTs - feedback for the monitor user
    IF cancelled_count > 0.
      MESSAGE s016(zewm_warehouse_task) WITH cancelled_count tu_num_ext INTO DATA(wts_cancelled) ##NEEDED.
      me->add_symsg_to_log( ).
    ENDIF.

*   REFRESH EWM buffers after the WT commit and READ the TU again - now WITH lock for the split
    /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   READ Direct delivery assignments again - now under lock (data may have changed meanwhile)
    TRY.
        DATA(bo_tu) = /scwm/cl_sr_bom=>get_instance(
                        )->get_bo_tu_by_key( is_tu_sr_act_num = CORRESPONDING #( tu_key ) ).

        bo_tu->get_tu_dlv( IMPORTING et_bo_tu_dlv = DATA(tu_deliveries) ).

      CATCH /scwm/cx_sr_error.
        me->tu_action->unlock( tu = result ).
        MESSAGE e001(zewm_sr) WITH tu_key-tu_num INTO dlv_read_failed.
        me->abort( use_symsg = abap_true ).
    ENDTRY.

*   CHECK Direct assignment removed meanwhile -> split not possible (cancellation already posted)
    IF NOT line_exists( tu_deliveries[ doccat = wmegc_doccat_pdo ] ).
      me->tu_action->unlock( tu = result ).
      MESSAGE e017(zewm_warehouse_task) WITH tu_num_ext INTO no_direct_dlv.
      me->abort( use_symsg = abap_true ).
    ENDIF.

*   REMOVE Direct assignment per outbound delivery order
*   .the loaded HUs stay assigned to the TU, so the later goods issue only hits the
*   .actually loaded part (the delivery split itself is done by the standard at goods issue)
    LOOP AT tu_deliveries REFERENCE INTO DATA(tu_delivery)
         WHERE doccat = wmegc_doccat_pdo.
      TRY.
          me->tu_action->remove_dlv_from_to( tu       = result
                                             delivery = tu_delivery->docid
                                             doccat   = wmegc_doccat_pdo ).
        CATCH zcx_ewm_sr INTO DATA(remove_error).
          me->tu_action->unlock( tu = result ).
          me->abort( exception = remove_error ).
      ENDTRY.
    ENDLOOP.

*   SAVE Assignment changes
    TRY.
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(save_error).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = save_error ).
    ENDTRY.

    me->tu_action->unlock( tu = result ).

*   LOG Split done (same message as the monitor status message)
*   .with cancellation message -> popup; without cancellation -> status message only
    MESSAGE s057(zewm_wmm_methods) WITH tu_num_ext INTO DATA(split_done) ##NEEDED.
    me->add_symsg_to_log( ).

*   SAVE & DISPLAY Application log (cancellation + split)
    me->save_and_display_log( ).

  ENDMETHOD.


  METHOD abort.

    IF ( use_symsg = abap_true ).
      TRY.
          RAISE EXCEPTION TYPE zcx_ewm_wmm
            USING MESSAGE.
        CATCH zcx_ewm_wmm INTO DATA(action_failed) ##NO_HANDLER.
      ENDTRY.
    ENDIF.

    ROLLBACK WORK.

    /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).

*   ADD Exception to log - with USE_SYMSG the exception created from sy-msg (ACTION_FAILED)
*   .CHANGED: before, the (initial) parameter EXCEPTION was passed in the USE_SYMSG case
    me->log_handler->add_exception( exception = COND #( WHEN action_failed IS BOUND THEN action_failed
                                                        ELSE exception ) ).
    me->save_and_display_log( commit_work = abap_true ).

    IF ( action_failed IS BOUND ).
      RAISE EXCEPTION action_failed.
    ELSEIF ( exception IS BOUND ).
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        EXPORTING
          previous = exception.
    ELSEIF ( sr_error IS BOUND AND sr_error->if_t100_message~t100key = sr_error->if_t100_message~default_textid ).
      IF ( sr_error->mo_log IS BOUND ).
        DATA(sr_severty) = sr_error->mo_log->get_severity( ).
        DATA(sr_protocols) = sr_error->mo_log->get_prot( ).
        READ TABLE sr_protocols REFERENCE INTO DATA(sr_protocol) WITH KEY type = sr_severty.
        IF ( sy-subrc <> 0 ).
          RAISE EXCEPTION TYPE zcx_ewm_wmm
            USING MESSAGE
            EXPORTING
              previous = sr_error.
        ELSE.
          MESSAGE ID sr_protocol->id TYPE sr_protocol->type NUMBER sr_protocol->number
            WITH sr_protocol->message_v1 sr_protocol->message_v2 sr_protocol->message_v3 sr_protocol->message_v4 INTO DATA(sr_protocol_error) ##NEEDED.
          RAISE EXCEPTION TYPE zcx_ewm_wmm
            USING MESSAGE.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
