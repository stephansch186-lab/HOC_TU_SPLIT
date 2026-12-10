CLASS zcl_ewm_wt_confirmation DEFINITION
  PUBLIC
  CREATE PROTECTED .

  PUBLIC SECTION.

    INTERFACES zif_ewm_wt_confirmation.

    METHODS get_queue_name
      IMPORTING
        !warehouse_task TYPE /scwm/s_ordim_o_int
      RETURNING
        VALUE(result)   TYPE trfcqnam .

    CLASS-METHODS get_instance
      IMPORTING
        !whno         TYPE /scwm/lgnum
      RETURNING
        VALUE(result) TYPE REF TO zcl_ewm_wt_confirmation .

    METHODS confirm_transportation_unit
      IMPORTING
        !wtcode          TYPE /scwm/de_wtcode DEFAULT wmegc_wtcode_wt
        !tu              TYPE /scwm/de_dtu_num
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int
        !commit_work     TYPE zewm_commit_work DEFAULT abap_false
        !log             TYPE REF TO /scwm/cl_log OPTIONAL
      RAISING
        zcx_ewm_warehouse_task.

    METHODS cancel_warehouse_tasks
      IMPORTING
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int
        !commit_work     TYPE zewm_commit_work DEFAULT abap_false
        !log             TYPE REF TO /scwm/cl_log OPTIONAL
      RETURNING
        VALUE(result)    TYPE i
      RAISING
        zcx_ewm_warehouse_task.

    METHODS get_whse_task_log_no
      IMPORTING
        !warehouse_task TYPE /scwm/s_ordim_o_int OPTIONAL
      RETURNING
        VALUE(result)   TYPE /scwm/de_tologno.

  PROTECTED SECTION.

    DATA whno TYPE /scwm/lgnum .
    DATA log_handler TYPE REF TO zcl_ewm_log.
    DATA wt_query TYPE REF TO zcl_ewm_wt_query.
    DATA bin_query TYPE REF TO zcl_ewm_st_bin_query.
    DATA exccode_srv TYPE REF TO zcl_ewm_wt_exception_code.

    METHODS init
      IMPORTING
        !whno TYPE /scwm/lgnum .

    METHODS post
      IMPORTING
        !warehouse_task TYPE /scwm/s_ordim_o_int
        !commit_work    TYPE zewm_commit_work DEFAULT abap_false
      RAISING
        zcx_ewm_wt_is_locked
        zcx_ewm_warehouse_task.

    METHODS get_open_whse_task
      IMPORTING
        !wt_num       TYPE /scwm/tanum
      RETURNING
        VALUE(result) TYPE /scwm/s_ordim_o_int
      RAISING
        zcx_ewm_wt_is_locked
        zcx_ewm_wt_is_completed
        zcx_ewm_warehouse_task.

    METHODS is_confirm_allowed
      IMPORTING
        !orig_whse_task TYPE /scwm/s_ordim_o_int
        !act_whse_task  TYPE /scwm/s_ordim_o_int
      RETURNING
        VALUE(result)   TYPE abap_boolean.

    METHODS has_destination_changed
      IMPORTING
        !orig_whse_task TYPE /scwm/s_ordim_o_int
        !act_whse_task  TYPE /scwm/s_ordim_o_int
      RETURNING
        VALUE(result)   TYPE abap_boolean.

    METHODS is_subsystem_relevant
      IMPORTING
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int
      RETURNING
        VALUE(result)    TYPE abap_boolean.

    METHODS set_destination
      IMPORTING
        !wtcode         TYPE /scwm/de_wtcode
        !warehouse_task TYPE /scwm/s_ordim_o_int
        !destination    TYPE zewm_s_wt_dst_loc
      RETURNING
        VALUE(result)   TYPE zewm_s_wt_conf_dst
      RAISING
        zcx_ewm_warehouse_task.

    METHODS set_destination_rsrc
      IMPORTING
        !wtcode         TYPE /scwm/de_wtcode
        !warehouse_task TYPE /scwm/s_ordim_o_int
        !destination    TYPE zewm_s_wt_dst_loc
      RETURNING
        VALUE(result)   TYPE zewm_s_wt_conf_dst
      RAISING
        zcx_ewm_warehouse_task.

    METHODS set_destination_bin
      IMPORTING
        !wtcode         TYPE /scwm/de_wtcode
        !warehouse_task TYPE /scwm/s_ordim_o_int
        !destination    TYPE zewm_s_wt_dst_loc
      RETURNING
        VALUE(result)   TYPE zewm_s_wt_conf_dst
      RAISING
        zcx_ewm_warehouse_task.

    METHODS set_destination_tu
      IMPORTING
        !wtcode         TYPE /scwm/de_wtcode
        !warehouse_task TYPE /scwm/s_ordim_o_int
        !destination    TYPE zewm_s_wt_dst_loc
      RETURNING
        VALUE(result)   TYPE zewm_s_wt_conf_dst
      RAISING
        zcx_ewm_warehouse_task.

    METHODS get_exception_4_chg_dest
      IMPORTING
        !conf           TYPE /scwm/to_conf
        !warehouse_task TYPE /scwm/s_ordim_o_int
      RETURNING
        VALUE(result)   TYPE /scwm/s_conf_exc
      RAISING
        zcx_ewm_warehouse_task.

    "! <p class="shorttext synchronized">Determines calling Application for WT Confirmation</p>
    METHODS det_wtcode
      IMPORTING
        !wtcode       TYPE /scwm/de_wtcode
        !destination  TYPE zewm_s_wt_dst_loc
      RETURNING
        VALUE(result) TYPE /scwm/de_wtcode.

    METHODS prepare_confirmation
      IMPORTING
        !wtcode          TYPE /scwm/de_wtcode
        !warehouse_task  TYPE /scwm/s_ordim_o_int OPTIONAL
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int OPTIONAL
        !destination     TYPE zewm_s_wt_dst_loc OPTIONAL
      RETURNING
        VALUE(result)    TYPE zewm_s_wt_confirm_data
      RAISING
        zcx_ewm_warehouse_task.

    METHODS execute_confirmation
      IMPORTING
        !data        TYPE zewm_s_wt_confirm_data
        !commit_work TYPE zewm_commit_work
      RAISING
        zcx_ewm_warehouse_task.

    METHODS throw_if_has_failed
      IMPORTING
        !messages TYPE bapirettab
        !severity TYPE bapi_mtype
      RAISING
        zcx_ewm_warehouse_task.

    METHODS cleanup
      IMPORTING
        !wt_num TYPE /scwm/tanum OPTIONAL.

    METHODS save_log_if_local
      IMPORTING
        !warehouse_task TYPE /scwm/s_ordim_o_int OPTIONAL
        !commit_work    TYPE zewm_commit_work DEFAULT abap_false.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_EWM_WT_CONFIRMATION IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->ZIF_EWM_WT_CONFIRMATION~POST
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [!CX!] ZCX_EWM_WT_IS_LOCKED
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ewm_wt_confirmation~post.

    me->post( warehouse_task = warehouse_task
              commit_work    = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->GET_OPEN_WHSE_TASK
* +-------------------------------------------------------------------------------------------------+
* | [--->] WT_NUM                         TYPE        /SCWM/TANUM
* | [<-()] RESULT                         TYPE        /SCWM/S_ORDIM_O_INT
* | [!CX!] ZCX_EWM_WT_IS_LOCKED
* | [!CX!] ZCX_EWM_WT_IS_COMPLETED
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_open_whse_task.

    TRY.
        result = CORRESPONDING #( me->wt_query->get_open( wt_num = wt_num
                                                          lock   = abap_true
                                                          read   = abap_true ) ).
      CATCH zcx_ewm_wt_is_locked INTO DATA(wt_is_locked).
        RAISE EXCEPTION wt_is_locked.
      CATCH zcx_ewm_warehouse_task INTO DATA(wt_not_found).
        me->wt_query->throw_if_is_completed( wt_num = wt_num ).
        RAISE EXCEPTION wt_not_found.
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->ZIF_EWM_WT_CONFIRMATION~POST_ASYNC
* +-------------------------------------------------------------------------------------------------+
* | [--->] SERVICE_CLASS                  TYPE        SEOCLSNAME(optional)
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ewm_wt_confirmation~post_async.

    DATA(queue_name) = me->get_queue_name( warehouse_task = warehouse_task ).

    CALL FUNCTION 'TRFC_SET_QIN_PROPERTIES'
      EXPORTING
        qin_name           = queue_name
      EXCEPTIONS
        invalid_queue_name = 1
        OTHERS             = 2.
    IF ( sy-subrc <> 0 ).
      RETURN.
    ENDIF.

    CALL FUNCTION 'Z_EWM_WT_CONFIRM'
      IN BACKGROUND TASK
      AS SEPARATE UNIT
      EXPORTING
        whno           = me->whno
        warehouse_task = warehouse_task ##ENH_OK
        service_class  = service_class
      EXCEPTIONS
        failed         = 1
        OTHERS         = 2.
    IF ( sy-subrc <> 0 ).
      ASSERT ID zewm_warehouse_task CONDITION 1 = 0.
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_EWM_WT_CONFIRMATION=>GET_INSTANCE
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* | [<-()] RESULT                         TYPE REF TO ZCL_EWM_WT_CONFIRMATION
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_instance.

    result = NEW #( ).

    result->init( whno = whno ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->GET_QUEUE_NAME
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [<-()] RESULT                         TYPE        TRFCQNAM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_queue_name.

    result = zcl_ewm_wt_service=>get_instance( whno = me->whno )->get_queue_name( warehouse_task = warehouse_task ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->INIT
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD init.

    me->whno = whno.

    me->log_handler = zcl_ewm_log=>get_instance( whno = whno ).

    me->wt_query = zcl_ewm_wt_query=>get_instance( whno = whno ).
    me->bin_query = zcl_ewm_st_bin_query=>get_instance( whno = whno ).

    me->exccode_srv = zcl_ewm_wt_exception_code=>get_instance( whno = whno ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->POST
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [!CX!] ZCX_EWM_WT_IS_LOCKED
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD post.

*   prepare log
    me->log_handler->set_active_log( log = log_handler->create_log( as_local = abap_true ) ).

*   READ and lock the open Warehouse Task (actual data)
    TRY.
        DATA(act_whse_task) = me->get_open_whse_task( wt_num = warehouse_task-tanum ).
      CATCH zcx_ewm_wt_is_completed.
        RETURN.
    ENDTRY.

*   CHECK If confirmation is still possible?
    IF ( me->is_confirm_allowed( orig_whse_task = warehouse_task
                                 act_whse_task  = act_whse_task ) = abap_false ).
*     .no
      me->cleanup( wt_num = act_whse_task-tanum ).
      RETURN.
    ENDIF.

*   PREPARE Confirmation
    DATA(conf_data) = me->prepare_confirmation( wtcode         = act_whse_task-wtcode
                                                warehouse_task = act_whse_task ).

*   EXECUTE Confirmation
    execute_confirmation( data        = conf_data
                          commit_work = commit_work ).

*   SAVE Application Log
    me->save_log_if_local( warehouse_task = act_whse_task
                           commit_work    = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->IS_CONFIRM_ALLOWED
* +-------------------------------------------------------------------------------------------------+
* | [--->] ORIG_WHSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] ACT_WHSE_TASK                  TYPE        /SCWM/S_ORDIM_O_INT
* | [<-()] RESULT                         TYPE        ABAP_BOOLEAN
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_confirm_allowed.

    result = abap_false.

    IF ( me->has_destination_changed( orig_whse_task = orig_whse_task
                                      act_whse_task  = act_whse_task ) = abap_true ).
      RETURN.
    ENDIF.

    result = abap_true.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->HAS_DESTINATION_CHANGED
* +-------------------------------------------------------------------------------------------------+
* | [--->] ORIG_WHSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] ACT_WHSE_TASK                  TYPE        /SCWM/S_ORDIM_O_INT
* | [<-()] RESULT                         TYPE        ABAP_BOOLEAN
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD has_destination_changed.

    result = abap_false.

    DATA(original) = CORRESPONDING zewm_s_wt_dst_loc( orig_whse_task ).
    DATA(actual) = CORRESPONDING zewm_s_wt_dst_loc( act_whse_task ).

    IF ( original = actual ).
      RETURN."nothing has changed
    ENDIF.

    MESSAGE w001 WITH act_whse_task-tanum INTO DATA(message) ##NEEDED.
    result = abap_true.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->PREPARE_CONFIRMATION
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT(optional)
* | [--->] WAREHOUSE_TASKS                TYPE        /SCWM/TT_ORDIM_O_INT(optional)
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC(optional)
* | [<-()] RESULT                         TYPE        ZEWM_S_WT_CONFIRM_DATA
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD prepare_confirmation.

    IF ( warehouse_task IS NOT INITIAL ).
      result = me->prepare_confirmation( wtcode          = wtcode
                                         warehouse_tasks = VALUE /scwm/tt_ordim_o_int( ( warehouse_task ) )
                                         destination     = destination ).
      RETURN.
    ENDIF.

    result-wtcode = me->det_wtcode( wtcode         = wtcode
                                    destination    = destination ).

    result-subst = me->is_subsystem_relevant( warehouse_tasks = warehouse_tasks ).

    result-confirmed_by = sy-uname.

    LOOP AT warehouse_tasks REFERENCE INTO DATA(wt).

      DATA(conf) = VALUE /scwm/to_conf( tanum = wt->tanum
                                        papos = lines( result-conf ) + 1 ).

      DATA(conf_dst) = me->set_destination( wtcode         = wtcode
                                            warehouse_task = wt->*
                                            destination    = destination ).

      conf-nlpla   = conf_dst-nlpla.
      conf-d_chg   = conf_dst-dhu_has_changed.
      conf-nlenr   = conf_dst-nlenr.
      conf-drsrc   = conf_dst-drsrc.
      conf-dtu_num = conf_dst-dtu_num.
      conf-dlogpos = conf_dst-dlogpos.

      INSERT conf INTO TABLE result-conf.

      IF ( conf_dst-has_changed = abap_true ).
        DATA(conf_exc) = me->get_exception_4_chg_dest( conf           = conf
                                                       warehouse_task = wt->* ).
        INSERT conf_exc INTO TABLE result-conf_exc.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->SET_DESTINATION_BIN
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC
* | [<-()] RESULT                         TYPE        ZEWM_S_WT_CONF_DST
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_destination_bin.

    result-dloc_type = wmegc_bin.

    IF ( destination-nlpla IS NOT INITIAL ).
      result-nlpla = destination-nlpla.
    ELSEIF ( warehouse_task-nlpla IS NOT INITIAL ).
      result-nlpla = warehouse_task-nlpla.
    ELSE.
      RAISE EXCEPTION TYPE zcx_ewm_warehouse_task MESSAGE e005 WITH space.
    ENDIF.

    IF ( result-nlpla = warehouse_task-nlpla ).
      CLEAR: result-nlpla.
      RETURN.
    ENDIF.

    TRY.
        DATA(bin) = me->bin_query->get( bin = result-nlpla ).
      CATCH zcx_ewm_storage_bin.
        RAISE EXCEPTION TYPE zcx_ewm_warehouse_task MESSAGE e005 WITH result-nlpla.
    ENDTRY.

    result-nltyp = bin-lgtyp.
    result-nlber = bin-lgber.
    result-nlpla = bin-lgpla.

    IF ( result-nltyp <> warehouse_task-nltyp ).
      result-has_changed = abap_true.
    ELSEIF ( warehouse_task-nlpla IS NOT INITIAL ).
      result-has_changed = abap_true.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->SET_DESTINATION_RSRC
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC
* | [<-()] RESULT                         TYPE        ZEWM_S_WT_CONF_DST
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_destination_rsrc.

    result-dloc_type = wmegc_rsrc.

    IF ( destination-dtu_num IS NOT INITIAL ).
      result-dtu_num = destination-dtu_num.
    ELSEIF ( warehouse_task-dtu_num IS NOT INITIAL ).
      result-dtu_num = warehouse_task-dtu_num.
    ELSE.
      RAISE EXCEPTION TYPE zcx_ewm_warehouse_task MESSAGE e004 WITH space.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->GET_EXCEPTION_4_CHG_DEST
* +-------------------------------------------------------------------------------------------------+
* | [--->] CONF                           TYPE        /SCWM/TO_CONF
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [<-()] RESULT                         TYPE        /SCWM/S_CONF_EXC
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_exception_4_chg_dest.

*   GET Exception Code
    TRY.
        DATA(exccode) = me->exccode_srv->get_change_bin_dest( whse_prces_cat = warehouse_task-trart ).
      CATCH zcx_ewm_exception_handling INTO DATA(exccode_not_defined).
        RAISE EXCEPTION TYPE zcx_ewm_warehouse_task
          EXPORTING
            previous = exccode_not_defined.
    ENDTRY.

*   RETURN Exception Code: Change Bin Destination
    result = VALUE #( tanum     = conf-tanum
                      papos     = conf-papos
                      exccode   = exccode-exccode
                      buscon    = exccode-buscon
                      exec_step = exccode-exec_step ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->SET_DESTINATION_TU
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC
* | [<-()] RESULT                         TYPE        ZEWM_S_WT_CONF_DST
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_destination_tu.

    result-dloc_type = wmegc_tu.

    IF ( destination-dtu_num IS NOT INITIAL ).
      result-dtu_num = destination-dtu_num.
    ELSEIF ( warehouse_task-dtu_num IS NOT INITIAL ).
      result-dtu_num = warehouse_task-dtu_num.
    ELSE.
      RAISE EXCEPTION TYPE zcx_ewm_warehouse_task MESSAGE e006 WITH space.
    ENDIF.

    IF ( result-dtu_num = warehouse_task-dtu_num ).
      CLEAR: result-dtu_num.
      RETURN.
    ENDIF.

    result-has_changed = abap_true.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->DET_WTCODE
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC
* | [<-()] RESULT                         TYPE        /SCWM/DE_WTCODE
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD det_wtcode.

    result = wtcode.

    IF ( destination-dloc_type = wmegc_rsrc ).
      result = wmegc_wtcode_rsrc.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->SAVE_LOG_IF_LOCAL
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT(optional)
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD save_log_if_local.

    DATA(log) = me->log_handler->get_active_log( ).

    IF (     me->log_handler->is_local( log = log ) = abap_false
         OR lines( log->mp_protocol ) = 0 ).
      RETURN."skip
    ENDIF.

    me->log_handler->set_subobject( subobject = wmegc_apl_subob_whs_task ).

    DATA(external_id) = me->get_whse_task_log_no( warehouse_task = warehouse_task ).

    me->log_handler->set_external_id( id = external_id ).

    me->log_handler->save_log( commit = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->GET_WHSE_TASK_LOG_NO
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT(optional)
* | [<-()] RESULT                         TYPE        /SCWM/DE_TOLOGNO
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_whse_task_log_no.

    IF ( warehouse_task-tologno IS NOT INITIAL ).
      result = warehouse_task-tologno.
      RETURN.
    ENDIF.

    CALL FUNCTION '/SCWM/TO_LOG_GET_LOGNR'
      EXPORTING
        iv_lgnum     = me->whno
        iv_memory    = abap_false
      IMPORTING
        ev_lognumber = result.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->CLEANUP
* +-------------------------------------------------------------------------------------------------+
* | [--->] WT_NUM                         TYPE        /SCWM/TANUM(optional)
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD cleanup.

    IF ( wt_num IS NOT INITIAL ).
      me->wt_query->unlock( wt_num = wt_num ).
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->THROW_IF_HAS_FAILED
* +-------------------------------------------------------------------------------------------------+
* | [--->] MESSAGES                       TYPE        BAPIRETTAB
* | [--->] SEVERITY                       TYPE        BAPI_MTYPE
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD throw_if_has_failed.

    IF ( severity CN wmegc_severity_eax ).
      RETURN.
    ENDIF.

    READ TABLE messages REFERENCE INTO DATA(error)
      WITH KEY type = severity.
    IF ( sy-subrc = 0 ).
      MESSAGE ID error->id TYPE error->type NUMBER error->number
        WITH error->message_v1 error->message_v2 error->message_v3 error->message_v4
        INTO DATA(message) ##NEEDED.
    ELSE.
      MESSAGE e003 INTO message.
    ENDIF.
    RAISE EXCEPTION TYPE zcx_ewm_warehouse_task
      USING MESSAGE.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->CONFIRM_TRANSPORTATION_UNIT
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE (default =WMEGC_WTCODE_WT)
* | [--->] TU                             TYPE        /SCWM/DE_DTU_NUM
* | [--->] WAREHOUSE_TASKS                TYPE        /SCWM/TT_ORDIM_O_INT
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [--->] LOG                            TYPE REF TO /SCWM/CL_LOG(optional)
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD confirm_transportation_unit.

*   prepare log
    me->log_handler->set_active_log( log = COND #( WHEN log IS BOUND THEN log
                                                   ELSE log_handler->create_log( as_local = abap_true ) ) ).

*   SET Destination data for Whse Task confirmation
    DATA(destination) = VALUE zewm_s_wt_dst_loc( dloc_type = wmegc_tu
                                                 dtu_num   = tu ).

*   PREPARE Confirmation
    DATA(conf_data) = me->prepare_confirmation( wtcode          = wtcode
                                                warehouse_tasks = warehouse_tasks
                                                destination     = destination ).

*   EXECUTE Confirmation
    execute_confirmation( data        = conf_data
                          commit_work = commit_work ).

*   SAVE Application Log
    me->save_log_if_local( warehouse_task = SWITCH #( lines( warehouse_tasks ) WHEN 1 THEN warehouse_tasks[ 1 ] )
                           commit_work    = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WT_CONFIRMATION->CANCEL_WAREHOUSE_TASKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASKS                TYPE        /SCWM/TT_ORDIM_O_INT
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [--->] LOG                            TYPE REF TO /SCWM/CL_LOG(optional)
* | [<-()] RESULT                         TYPE        I
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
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


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->IS_SUBSYSTEM_RELEVANT
* +-------------------------------------------------------------------------------------------------+
* | [--->] WAREHOUSE_TASKS                TYPE        /SCWM/TT_ORDIM_O_INT
* | [<-()] RESULT                         TYPE        ABAP_BOOLEAN
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_subsystem_relevant.

    result = abap_false.

    LOOP AT warehouse_tasks TRANSPORTING NO FIELDS
      WHERE kzsub IS NOT INITIAL.
      EXIT.
    ENDLOOP.
    IF ( sy-subrc = 0 ).
      result = abap_true.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->SET_DESTINATION
* +-------------------------------------------------------------------------------------------------+
* | [--->] WTCODE                         TYPE        /SCWM/DE_WTCODE
* | [--->] WAREHOUSE_TASK                 TYPE        /SCWM/S_ORDIM_O_INT
* | [--->] DESTINATION                    TYPE        ZEWM_S_WT_DST_LOC
* | [<-()] RESULT                         TYPE        ZEWM_S_WT_CONF_DST
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_destination.

    IF (    wtcode = wmegc_wtcode_rsrc
         OR destination-dloc_type = wmegc_rsrc
         OR destination-drsrc IS NOT INITIAL ).
      result = me->set_destination_rsrc( wtcode         = wtcode
                                         warehouse_task = warehouse_task
                                         destination    = destination ).
      RETURN.
    ENDIF.

    IF (    destination-dloc_type = wmegc_bin
         OR destination-nlpla IS NOT INITIAL
         OR destination-dlogpos IS NOT INITIAL ).
      result = me->set_destination_bin( wtcode         = wtcode
                                        warehouse_task = warehouse_task
                                        destination    = destination ).
      RETURN.
    ENDIF.

    IF (    destination-dloc_type = wmegc_tu
         OR destination-dtu_num IS NOT INITIAL ).
      result = me->set_destination_tu( wtcode         = wtcode
                                       warehouse_task = warehouse_task
                                       destination    = destination ).
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WT_CONFIRMATION->EXECUTE_CONFIRMATION
* +-------------------------------------------------------------------------------------------------+
* | [--->] DATA                           TYPE        ZEWM_S_WT_CONFIRM_DATA
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK
* | [!CX!] ZCX_EWM_WAREHOUSE_TASK
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD execute_confirmation.

    DATA updated_whse_tasks TYPE /scwm/tt_ltap_vb ##NEEDED.
    DATA messages  TYPE bapirettab.
    DATA severity TYPE bapi_mtype.

    CALL FUNCTION '/SCWM/TO_CONFIRM'
      EXPORTING
        iv_lgnum         = me->whno
        iv_subst         = data-subst
        iv_qname         = data-confirmed_by
        iv_creto         = data-creto
        iv_wtcode        = data-wtcode
        iv_update_task   = abap_false
        iv_commit_work   = abap_false
        iv_processor_det = data-processor_det
        it_conf          = data-conf
        it_conf_exc      = data-conf_exc
      IMPORTING
        et_ltap_vb       = updated_whse_tasks
        et_bapiret       = messages
        ev_severity      = severity.

    me->log_handler->add_messages( messages = messages ).

    me->throw_if_has_failed( messages = messages
                             severity = severity ).

    IF ( commit_work = abap_true ).
      COMMIT WORK AND WAIT.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_EWM_WT_CONFIRMATION=>ZIF_EWM_WT_CONFIRMATION~GET_INSTANCE
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* | [<-()] RESULT                         TYPE REF TO ZIF_EWM_WT_CONFIRMATION
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ewm_wt_confirmation~get_instance.

    result = get_instance( whno = whno ).

  ENDMETHOD.
ENDCLASS.
