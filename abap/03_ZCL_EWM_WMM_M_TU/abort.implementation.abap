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
