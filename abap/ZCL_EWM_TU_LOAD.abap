CLASS zcl_ewm_tu_load DEFINITION
  PUBLIC
  FINAL
  CREATE PROTECTED .

  PUBLIC SECTION.

    CLASS-METHODS get_instance
      IMPORTING
        !whno         TYPE /scwm/lgnum
      RETURNING
        VALUE(result) TYPE REF TO zcl_ewm_tu_load .
    "! <p class="shorttext synchronized">Confirms all active HU Whse Tasks with activity loading</p>
    METHODS confirm_open_whse_tasks
      IMPORTING
        !transportation_unit TYPE REF TO /scwm/cl_sr_bo_tu
        !log                 TYPE REF TO /scwm/cl_log OPTIONAL
        !commit_work         TYPE zewm_commit_work DEFAULT abap_false
      RETURNING
        VALUE(result)        TYPE /scwm/de_ex_tu_hu_counter
      RAISING
        zcx_ewm_sr .
    METHODS cancel_open_whse_tasks
      IMPORTING
        !transportation_unit TYPE REF TO /scwm/cl_sr_bo_tu
        !log                 TYPE REF TO /scwm/cl_log OPTIONAL
        !commit_work         TYPE zewm_commit_work DEFAULT abap_false
      RETURNING
        VALUE(result)        TYPE /scwm/de_ex_tu_hu_counter
      RAISING
        zcx_ewm_sr .
  PROTECTED SECTION.

    DATA whno TYPE /scwm/lgnum.
    DATA log_handler TYPE REF TO zcl_ewm_log.
    DATA busobj_manager TYPE REF TO /scwm/cl_sr_bom.
    DATA wt_query TYPE REF TO zcl_ewm_wt_query.
    DATA wt_conf_srv TYPE REF TO zcl_ewm_wt_confirmation.

    METHODS init
      IMPORTING
        !whno TYPE /scwm/lgnum.

    "! <p class="shorttext synchronized">CHECK If Transportation Unit is docked at door?</p>
    METHODS is_tu_docked_at_door
      IMPORTING
        !transportation_unit TYPE REF TO /scwm/cl_sr_bo_tu
      RETURNING
        VALUE(result)        TYPE /scwm/s_bo_tu_door
      RAISING
        zcx_ewm_sr.

    METHODS get_active_whse_tasks
      IMPORTING
        !transportation_unit TYPE REF TO /scwm/cl_sr_bo_tu
      RETURNING
        VALUE(result)        TYPE /scwm/tt_ordim_o
      RAISING
        zcx_ewm_sr.

    METHODS save_log_if_local
      IMPORTING
        transportation_unit TYPE REF TO /scwm/cl_sr_bo_tu
        commit_work         TYPE zewm_commit_work DEFAULT abap_false.

    METHODS get_staging_bins_by_tu
      IMPORTING
        tu            TYPE REF TO /scwm/cl_sr_bo_tu
      RETURNING
        VALUE(result) TYPE /scwm/tt_lgpla_r
      RAISING
        zcx_ewm_sr.
    METHODS get_bins_by_door
      IMPORTING
        door          TYPE /scwm/s_bo_tu_door-door
      RETURNING
        VALUE(result) TYPE /scwm/tt_lgpla_r.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_EWM_TU_LOAD IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_EWM_TU_LOAD=>GET_INSTANCE
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* | [<-()] RESULT                         TYPE REF TO ZCL_EWM_TU_LOAD
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_instance.

    result = NEW #( ).

    result->init( whno = whno ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->INIT
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD init.

    me->whno = whno.

    me->log_handler = zcl_ewm_log=>get_instance( whno = whno ).

    me->busobj_manager = zcl_ewm_sr_bom=>get_instance( ).

    me->wt_query = zcl_ewm_wt_query=>get_instance( whno = whno ).

    me->wt_conf_srv = zcl_ewm_wt_confirmation=>get_instance( whno = whno ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->IS_TU_DOCKED_AT_DOOR
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<-()] RESULT                         TYPE        /SCWM/S_BO_TU_DOOR
* | [!CX!] ZCX_EWM_SR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_tu_docked_at_door.

    DATA(tu_door) = zcl_ewm_tu_door=>get_instance( whno           = me->whno
                                                   busobj_manager = me->busobj_manager ).

    result = tu_door->get_active_door( tu = transportation_unit ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_TU_LOAD->CONFIRM_OPEN_WHSE_TASKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [--->] LOG                            TYPE REF TO /SCWM/CL_LOG(optional)
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [<-()] RESULT                         TYPE        /SCWM/DE_EX_TU_HU_COUNTER
* | [!CX!] ZCX_EWM_SR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD confirm_open_whse_tasks.

*   PREPARE Application log
    me->log_handler->set_active_log( log = COND #( WHEN log IS BOUND THEN log
                                                   ELSE log_handler->create_log( as_local = abap_true ) ) ).

*   CHECK If Transportation Unit is already docked at door?
    IF ( me->is_tu_docked_at_door( transportation_unit = transportation_unit ) = abap_false ).
*     .no - nothing to do
      RETURN.
    ENDIF.

*   GET Already created active loading Warehouse Tasks for this Transportation Unit "only select open loading wts that go to the current active door
    DATA(warehouse_tasks) = me->get_active_whse_tasks( transportation_unit = transportation_unit ).

*   CHECK No open loading Warehouse Task at the active door -> error (nothing to load)
*   .CHANGED: moved 1:1 from GET_ACTIVE_WHSE_TASKS - the cancellation for the TU split
*   .needs the empty result without exception; behaviour of LOAD is unchanged
    IF ( lines( warehouse_tasks ) = 0 ).
*     get current active door
      DATA(tu_door) = zcl_ewm_tu_door=>get_instance( whno           = me->whno
                                                     busobj_manager = me->busobj_manager ).
      DATA(active_door) = tu_door->get_active_door( tu = transportation_unit ).
      RAISE EXCEPTION TYPE zcx_ewm_sr MESSAGE e017(zewm_sr) WITH transportation_unit->get_num( )-tu_num active_door-door.
    ENDIF.

*   EXEC Warehouse Task confirmation
    TRY.
        me->wt_conf_srv->confirm_transportation_unit( wtcode          = wmegc_wtcode_procs "process-oriented storage ctrl is active
                                                      tu              = transportation_unit->get_num( )-tu_num
                                                      warehouse_tasks = CORRESPONDING #( warehouse_tasks )
                                                      commit_work     = commit_work
                                                      log             = me->log_handler->get_active_log( ) ).
      CATCH zcx_ewm_warehouse_task INTO DATA(confirmation_failed).
        me->save_log_if_local( transportation_unit = transportation_unit
                               commit_work         = commit_work ).
        RAISE EXCEPTION TYPE zcx_ewm_sr
          EXPORTING
            previous = confirmation_failed.
    ENDTRY.
    result = lines( warehouse_tasks ).

*   SAVE Application Log
    me->save_log_if_local( transportation_unit = transportation_unit
                           commit_work         = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_TU_LOAD->CANCEL_OPEN_WHSE_TASKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [--->] LOG                            TYPE REF TO /SCWM/CL_LOG(optional)
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* | [<-()] RESULT                         TYPE        /SCWM/DE_EX_TU_HU_COUNTER
* | [!CX!] ZCX_EWM_SR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD cancel_open_whse_tasks.

*   PREPARE Application log
    me->log_handler->set_active_log( log = COND #( WHEN log IS BOUND THEN log
                                                   ELSE log_handler->create_log( as_local = abap_true ) ) ).

*   CHECK Transportation Unit docked at door?
*   .IS_TU_DOCKED_AT_DOOR raises ZCX_EWM_SR if the TU has no active door (it never returns an initial door)
*   .-> abort with the specific message E015, the original exception is kept as PREVIOUS
*   .log is saved BEFORE the message is set, so sy-msg is not overwritten
    TRY.
        me->is_tu_docked_at_door( transportation_unit = transportation_unit ).
      CATCH zcx_ewm_sr INTO DATA(no_active_door).
        me->save_log_if_local( transportation_unit = transportation_unit
                               commit_work         = commit_work ).
        MESSAGE e015(zewm_warehouse_task) WITH transportation_unit->get_num_ext( )-tu_num_ext
          INTO DATA(not_docked) ##NEEDED.
        RAISE EXCEPTION TYPE zcx_ewm_sr
          USING MESSAGE
          EXPORTING
            previous = no_active_door.
    ENDTRY.

*   GET Already created active loading Warehouse Tasks for this Transportation Unit
*   .only open loading WTs that go to the current active door
    DATA(warehouse_tasks) = me->get_active_whse_tasks( transportation_unit = transportation_unit ).

*   CHECK No open loading Warehouse Task -> nothing to cancel, result = 0, the caller (split) continues
    IF ( lines( warehouse_tasks ) = 0 ).
      me->save_log_if_local( transportation_unit = transportation_unit
                             commit_work         = commit_work ).
      RETURN.
    ENDIF.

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


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->GET_ACTIVE_WHSE_TASKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<-()] RESULT                         TYPE        /SCWM/TT_ORDIM_O
* | [!CX!] ZCX_EWM_SR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_active_whse_tasks.

    TRY.
        DATA(whse_tasks) = me->wt_query->get_open_by_dst_tu( tu   = transportation_unit->get_num( )-tu_num
                                                             read = abap_false ).
      CATCH zcx_ewm_warehouse_task ##NO_HANDLER.
    ENDTRY.

*   filter whse task if they are not staged at active door
    DATA(staging_bins) = me->get_staging_bins_by_tu( tu = transportation_unit ).
    DELETE whse_tasks WHERE vlpla NOT IN staging_bins.

*   RETURN Open HU warehouse tasks only
*   .CHANGED: an empty result is no error here any more - the caller decides
*   .(CONFIRM_OPEN_WHSE_TASKS: error e017, CANCEL_OPEN_WHSE_TASKS: nothing to cancel)
    result = VALUE #( FOR <wt> IN whse_tasks WHERE ( flghuto = abap_true
                      AND                            tostat  = wmegc_to_open )
                      (                                      <wt> ) ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->SAVE_LOG_IF_LOCAL
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_FALSE)
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD save_log_if_local.

    DATA(log) = me->log_handler->get_active_log( ).

    IF (     me->log_handler->is_local( log = log ) = abap_false
         OR lines( log->mp_protocol ) = 0 ).
      RETURN."skip
    ENDIF.

    me->log_handler->set_subobject( subobject = wmegc_apl_subob_whs_task ).

    DATA(external_id) = |{ me->whno } { transportation_unit->get_num_ext( )-tu_num } { transportation_unit->get_num_ext( )-tu_num_ext }|.
    me->log_handler->set_external_id( id = external_id ).

    me->log_handler->save_log( commit = commit_work ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->GET_STAGING_BINS_BY_TU
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<-()] RESULT                         TYPE        /SCWM/TT_LGPLA_R
* | [!CX!] ZCX_EWM_SR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_staging_bins_by_tu.

    DATA(tu_door) = zcl_ewm_tu_door=>get_instance( whno           = me->whno
                                                   busobj_manager = me->busobj_manager ).

    DATA(active_door) = tu_door->get_active_door( tu = tu ).

*   get range of bins by door
    result = me->get_bins_by_door( door = active_door-door ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_TU_LOAD->GET_BINS_BY_DOOR
* +-------------------------------------------------------------------------------------------------+
* | [--->] DOOR                           TYPE        /SCWM/S_BO_TU_DOOR-DOOR
* | [<-()] RESULT                         TYPE        /SCWM/TT_LGPLA_R
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_bins_by_door.

    SELECT *
      FROM /scwm/stadet_out
      INTO TABLE @DATA(bins)
      WHERE door = @door
      AND lgnum = @me->whno.

*   create range table
    LOOP AT bins REFERENCE INTO DATA(bin).
      APPEND VALUE rsdsselopt(
          sign   = wmegc_sign_inclusive
          option = wmegc_option_eq
          low    = bin->stabay ) TO result.
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
