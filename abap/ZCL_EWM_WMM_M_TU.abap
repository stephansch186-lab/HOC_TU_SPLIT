class ZCL_EWM_WMM_M_TU definition
  public
  create public .

public section.

    "!  <p class="shorttext synchronized">get instance</p>
  class-methods GET_INSTANCE
    importing
      !WHNO type /SCWM/LGNUM
    returning
      value(RESULT) type ref to ZCL_EWM_WMM_M_TU .
    "!  <p class="shorttext synchronized">set door assignment</p>
  methods DOOR_ASSIGNMENT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !DOOR type /SCWM/DE_DOOR
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type /SCWM/S_BO_TU_DOOR
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set check-in</p>
  methods CHECK_IN
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !ARRIVAL_CHECK_DATA type ABAP_BOOLEAN optional
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set check-in data</p>
  methods CHECK_IN_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set check-in &amp; arrival data</p>
  methods CHECK_ARRIVAL_IN_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
    "!	<p class="shorttext synchronized">check if check-in is allowed</p>
  methods IS_CHECK_OUT_ALLOWED
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ABAP_BOOLEAN
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set check-out</p>
  methods CHECK_OUT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set check-out data</p>
  methods CHECK_OUT_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
    "!	<p class="shorttext synchronized">set arrival at door</p>
  methods ARRIVAL_AT_DOOR
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !DOOR type /SCWM/DE_DOOR optional
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !HIDE_CHECKS type ABAP_BOOLEAN optional
    returning
      value(RESULT) type /SCWM/S_BO_TU_DOOR
    raising
      ZCX_EWM_WMM .
    "!	<p class="shorttext synchronized">set arrival at door data</p>
  methods ARRIVAL_AT_DOOR_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
  methods SPLIT_BY_LOADED_HUS
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set departure from door</p>
  methods DEPARTURE_FROM_DOOR
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set departure from door data</p>
  methods DEPARTURE_FROM_DOOR_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
    "! <p class="shorttext synchronized">set departure &amp; check-out data</p>
  methods DEPARTURE_CHECK_OUT_DATA
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    exporting
      !TU type ref to /SCWM/CL_SR_BO_TU
      !ARRIVAL_TS type /SCMB/DE_SR_ACT_START_ACTUAL
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">check if departure is possible</p>
  methods IS_DEPARTURE_ALLOWED
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ABAP_BOOLEAN
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">delete door assignment</p>
  methods DELETE_DOOR_ASSIGNMENT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !DOOR type /SCWM/DE_DOOR
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  methods CHECK_IN__ASSIGNMNT__ARRIVAL
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !DOOR type /SCWM/DE_DOOR
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  methods CHECK_IN__ASSIGNMNT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !DOOR type /SCWM/DE_DOOR
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  methods CREATE_WAVE_BY_TU
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    raising
      ZCX_EWM_WMM .
  methods RELEASE_WAVE_BY_TU
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    raising
      ZCX_EWM_WMM .
  methods LOADING_COMPLETED
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "! <p class="shorttext synchronized">Confirms all active HU Whse Tasks with activity loading</p>
  methods LOAD
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
    returning
      value(RESULT) type /SCWM/DE_EX_TU_HU_COUNTER
    raising
      ZCX_EWM_WMM .
  methods DISPLAY_CHECK_LOG
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">set all relevant checks</p>
  methods SET_ALL_CHECKS
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !CLEANUP type ABAP_BOOLEAN default ABAP_TRUE
      !SAVE type ABAP_BOOLEAN default ABAP_FALSE
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "! <p class="shorttext synchronized">print control slip</p>
  methods PRINT_CTRL_SLIP
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "! <p class="shorttext synchronized">print truck check document</p>
  methods PRINT_TRUCK_CHECK
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
protected section.

  data WHNO type /SCWM/LGNUM .
  data BUSOBJ_MANAGER type ref to /SCWM/CL_SR_BOM .
  data LOG_HANDLER type ref to ZCL_EWM_LOG .
  data TU_ACTION type ref to ZCL_EWM_TU_ACTION .
  data TU_CHECK type ref to ZCL_EWM_TU_CHECK .
  data TU_DOOR type ref to ZCL_EWM_TU_DOOR .

    "!  <p class="shorttext synchronized">init data</p>
  methods INIT
    importing
      !WHNO type /SCWM/LGNUM .
    "!  <p class="shorttext synchronized">save and display log popup</p>
  methods SAVE_AND_DISPLAY_LOG
    importing
      !COMMIT_WORK type ZEWM_COMMIT_WORK default ABAP_TRUE .
    "!  <p class="shorttext synchronized">get log id for transportation unit</p>
  methods GET_TU_LOG_ID
    importing
      !TRANSPORTATION_UNIT type ref to /SCWM/CL_SR_BO_TU
    returning
      value(RESULT) type BALNREXT .
    "!  <p class="shorttext synchronized">raise exception</p>
  methods ABORT
    importing
      !EXCEPTION type ref to ZCX_EWM optional
      !USE_SYMSG type ABAP_BOOL optional
      !SR_ERROR type ref to /SCWM/CX_SR_ERROR optional
    raising
      ZCX_EWM_WMM .
    "!  <p class="shorttext synchronized">read and lock transportation unit</p>
  methods READ_AND_LOCK
    importing
      !TU_NUM type /SCWM/S_TU_SR_ACT_NUM
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
    "!	<p class="shorttext synchronized">read transportation unit w/o lock</p>
  methods READ
    importing
      !TU_NUM type /SCWM/S_TU_SR_ACT_NUM
    returning
      value(RESULT) type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  methods SHOW_LOAD_EQUIP_POPUP
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
    raising
      ZCX_EWM_WMM .
  methods HAS_DIRECT_DLV_ASSIGNMENT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
    returning
      value(RESULT) type ABAP_BOOL
    raising
      /SCWM/CX_SR_ERROR .
  methods ADD_SYMSG_TO_LOG .
  methods IS_SPLIT_RELEVANT
    importing
      !TU type ref to /SCWM/CL_SR_BO_TU
    returning
      value(RESULT) type ABAP_BOOL .
  methods CHECK_DIRECT_DLV_ASSIGNMENT
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !TU type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  methods CANCEL_LOADING_WHSE_TASKS
    importing
      !TU type ref to /SCWM/CL_SR_BO_TU
      !LOG type ref to /SCWM/CL_LOG
    raising
      ZCX_EWM_WMM .
  methods REMOVE_DIRECT_DLV_ASSIGNMENTS
    importing
      !TU_KEY type ZEWM_S_SR_TU_NUM_EXT
      !TU type ref to /SCWM/CL_SR_BO_TU
    raising
      ZCX_EWM_WMM .
  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_EWM_WMM_M_TU IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->ARRIVAL_AT_DOOR
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] DOOR                           TYPE        /SCWM/DE_DOOR(optional)
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] HIDE_CHECKS                    TYPE        ABAP_BOOLEAN(optional)
* | [<-()] RESULT                         TYPE        /SCWM/S_BO_TU_DOOR
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD arrival_at_door.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    DATA(tu) = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   get active door
    TRY.
        DATA(active_door) = me->tu_door->get_active_door( tu = tu ).
      CATCH zcx_ewm_sr ##NO_HANDLER.
    ENDTRY.
    IF ( active_door IS NOT INITIAL ).
      me->tu_action->unlock( tu = tu ).
      IF (    door IS INITIAL
           OR door = active_door-door ).
        result = active_door.
        RETURN.
      ENDIF.
      MESSAGE e009 WITH tu->get_num_ext( )-tu_num_ext active_door-door INTO DATA(message) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

*   show data popup
    IF ( hide_checks = abap_false ).
      me->arrival_at_door_data( tu_key  = tu_key
                                cleanup = abap_false
                                save    = abap_false ).
    ENDIF.

*   arrival at door
    TRY.
        me->tu_action->arrival_at_door( tu   = tu
                                        door = door ).
        me->tu_action->save( commit = abap_true ).
        result = me->tu_door->get_active_door( tu = tu ).
      CATCH zcx_ewm_sr INTO DATA(arrival_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = arrival_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DISPLAY_CHECK_LOG
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD display_check_log.

*   read tu
    DATA(tu) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   show log
    DATA(tu_checks) = zcl_ewm_tu_truck_checks=>get_instance( whno = me->whno ).
    TRY.
        tu_checks->show_check_log( tu = tu ).
      CATCH zcx_ewm_sr INTO DATA(log_failed).
        me->abort( exception = log_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_IN
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] ARRIVAL_CHECK_DATA             TYPE        ABAP_BOOLEAN(optional)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_in.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   check if this transportation unit is already checked-out?
    IF ( me->tu_check->is_checked_out( tu = result ) = abap_true ).
      me->tu_action->unlock( tu = result ).
      MESSAGE e013 WITH result->get_num_ext( )-tu_num_ext INTO DATA(message) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

*   check if this transportation unit is already checked-in?
    IF ( me->tu_check->is_checked_in( tu = result ) = abap_true ).
      me->tu_action->unlock( tu = result ).
      RETURN."nothing to do
    ENDIF.

*   get relevant check-in data from user
    IF ( arrival_check_data = abap_true ).
      me->check_arrival_in_data(
        EXPORTING
          tu_key     = tu_key
          cleanup    = abap_false
          save       = abap_false
        IMPORTING
          arrival_ts = DATA(arrival_ts) ).
    ELSE.
      me->check_in_data(
        EXPORTING
          tu_key     = tu_key
          cleanup    = abap_false
          save       = abap_false
        IMPORTING
          arrival_ts = arrival_ts ).
    ENDIF.
    IF ( arrival_ts IS INITIAL ).
      arrival_ts = zcl_ewm_date_time=>get_instance( whno = me->whno )->get_timestamp( date = sy-datum
                                                                                      time = sy-uzeit ).
    ENDIF.

*   check in
    TRY.
        me->tu_action->check_in( tu         = result
                                 checked_in = arrival_ts ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(check_in_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = check_in_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_IN_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_in_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_check_in.
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_check_in.
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup(
          EXPORTING
            step       = step
            tu         = tu
            save       = save
          IMPORTING
            arrival_ts = arrival_ts ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_IN__ASSIGNMNT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] DOOR                           TYPE        /SCWM/DE_DOOR
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_in__assignmnt.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

**   check-in - if not done before
*    result = me->check_in( tu_key  = tu_key ).

*   door assignment - if not done before
    me->door_assignment( tu_key  = tu_key
                         door    = door ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_IN__ASSIGNMNT__ARRIVAL
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] DOOR                           TYPE        /SCWM/DE_DOOR
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_in__assignmnt__arrival.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    DATA(tu) = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   get active door
    TRY.
        DATA(active_door) = me->tu_door->get_active_door( tu = tu ).
      CATCH zcx_ewm_sr ##NO_HANDLER.
    ENDTRY.

*   CHECK if checks are needed
    IF ( me->tu_check->is_checked_in( tu = tu ) = abap_false ).
      DATA(perform_checkin) = abap_true.
    ENDIF.

*   check-in - if not done before
    result = me->check_in( tu_key             = tu_key
                           arrival_check_data = abap_true ).

*   door assignment - if not done before
    me->door_assignment( tu_key  = tu_key
                         door    = door ).

*   arrival at door - if not done before
    me->arrival_at_door( tu_key       = tu_key
                         door         = door
                         hide_checks  = perform_checkin ).

    result = tu.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->IS_CHECK_OUT_ALLOWED
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE        ABAP_BOOLEAN
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_check_out_allowed.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = abap_true.

    DATA(tu) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   CHECK if TU loading completed
    IF ( tu_check->is_load_complete( tu = tu ) = abap_false ).
      result = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_OUT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_out.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   check if transportation unit is already checked out
    IF ( me->tu_check->is_checked_out( tu = result ) = abap_true ).
      me->tu_action->unlock( tu = result ).
      RETURN."nothing to do
    ENDIF.

*   check if transportation unit is checked in
    IF ( me->tu_check->is_checked_in( tu = result ) = abap_false ).
      me->tu_action->unlock( tu = result ).
      MESSAGE e011 WITH result->get_num_ext( )-tu_num_ext INTO DATA(message) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

* Enhancement based on HLPL-729 C-KOCH 19.07.2023
    IF ( me->tu_check->are_tu_dlvs_completed( tu = result ) = abap_false ).
      me->tu_action->unlock( tu = result ).
      MESSAGE e055 WITH result->get_num_ext( )-tu_num_ext INTO DATA(dlv_not_complete) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

* End of Enhancement

*   SHOW checks
    IF (     me->tu_check->is_departed_from_door( tu = result ) = abap_false
         AND me->tu_check->is_arrived_at_door( tu = result ) = abap_true ).
      me->departure_check_out_data( tu_key  = tu_key
                                    cleanup = abap_false
                                    save    = abap_false ).
    ELSE.
      me->check_out_data( tu_key  = tu_key
                          cleanup = abap_false
                          save    = abap_false ).
    ENDIF.

*   show loading equipment
    TRY.
        me->show_load_equip_popup( tu_key = tu_key ).
      CATCH zcx_ewm_wmm ##NO_HANDLER.
    ENDTRY.

*   check door departure
    IF (     me->tu_check->is_departed_from_door( tu = result ) = abap_false
         AND me->tu_check->is_arrived_at_door( tu = result ) = abap_true ).
      TRY.
          me->tu_action->departure_from_door( tu   = result ).
        CATCH zcx_ewm_sr INTO DATA(departure_failed).
          me->tu_action->unlock( tu = result ).
          me->abort( exception = departure_failed ).
      ENDTRY.
    ENDIF.

*   check out and save
    TRY.
        me->tu_action->check_out( tu = result ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(check_out_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = check_out_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_ARRIVAL_IN_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_arrival_in_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_check_in.
      DATA(add_steps) = VALUE /scwm/tt_mfg_name_komp( ( zif_ewm_tu_truck_checks_c=>wmm_gr_arrival ) ).
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_check_in.
      add_steps = VALUE /scwm/tt_mfg_name_komp( ( zif_ewm_tu_truck_checks_c=>wmm_gi_arrival ) ).
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup(
          EXPORTING
            step             = step
            additional_steps = add_steps
            tu               = tu
            save             = save
          IMPORTING
            arrival_ts       = arrival_ts ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->SHOW_LOAD_EQUIP_POPUP
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD show_load_equip_popup.

* init service
    DATA(handler) = zcl_ewm_wmm_m_leq=>get_instance( whno = me->whno ).

* SHOW popups
    handler->get_load_equip_by_tu( key = tu_key ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CREATE_WAVE_BY_TU
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD create_wave_by_tu.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   PREPARE Application log
    DATA(log) = NEW /scwm/cl_log( iv_lgnum  = me->whno
                                  iv_balobj = zif_ewm_log_c=>object_sr ).
    me->log_handler->set_active_log( log      = log
                                     object   = zif_ewm_log_c=>object_sr
                                     as_local = abap_true ).

*   GET Transportation Unit
    DATA(transportation_unit) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   SET Application log ID
    me->log_handler->set_external_id( id = me->get_tu_log_id( transportation_unit = transportation_unit ) ).

*   create wave
    DATA(wave_srv) = zcl_ewm_wave_action=>get_instance( whno = me->whno ).

    TRY.
        wave_srv->create_waves_by_tu( transportation_unit = transportation_unit
                                      log                 = log ).
        wave_srv->save( commit = abap_true ).
      CATCH zcx_ewm_wave INTO DATA(wave_creation_failed).
        me->abort( exception = wave_creation_failed ).
    ENDTRY.

    me->save_and_display_log( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DELETE_DOOR_ASSIGNMENT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] DOOR                           TYPE        /SCWM/DE_DOOR
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD delete_door_assignment.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   check if this transportation unit is assigned to this door
    IF ( me->tu_check->is_door_assigned( tu   = result
                                         door = door ) = abap_false ).
      me->tu_action->unlock( tu = result ).
      RETURN."nothing to do
    ENDIF.

*   delete door assignment
    TRY.
        me->tu_action->delete_door_assignmnt( tu   = result
                                              door = door ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(door_assgmt_deletion_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = door_assgmt_deletion_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->IS_DEPARTURE_ALLOWED
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE        ABAP_BOOLEAN
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_departure_allowed.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = abap_true.

    DATA(tu) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   CHECK if TU loading completed
    IF ( tu_check->is_load_complete( tu = tu ) = abap_false ).
      result = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DEPARTURE_FROM_DOOR
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD departure_from_door.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   check if this transportation unit has already departed from door
    IF ( me->tu_check->is_departed_from_door( tu = result ) = abap_true ).
      me->tu_action->unlock( tu = result ).
      RETURN. "nothing to do
    ENDIF.

*   get active door
    TRY.
        DATA(door) = me->tu_door->get_active_door( tu = result ).
      CATCH zcx_ewm_sr.
        me->tu_action->unlock( tu = result ).
        RETURN. "nothing to do
    ENDTRY.

*   set departure data
    me->departure_from_door_data( tu_key  = tu_key
                                  cleanup = abap_false
                                  save    = abap_false ).

*   departure from door
    TRY.
        me->tu_action->departure_from_door( tu   = result
                                        door = door ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(departure_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = departure_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DEPARTURE_CHECK_OUT_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD departure_check_out_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_check_out.
      DATA(add_steps) = VALUE /scwm/tt_mfg_name_komp( ( zif_ewm_tu_truck_checks_c=>wmm_gr_departure ) ).
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_check_out.
      add_steps = VALUE /scwm/tt_mfg_name_komp( ( zif_ewm_tu_truck_checks_c=>wmm_gi_departure ) ).
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup(
          EXPORTING
            step             = step
            additional_steps = add_steps
            tu               = tu
            save             = save
          IMPORTING
            arrival_ts = arrival_ts ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DOOR_ASSIGNMENT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] DOOR                           TYPE        /SCWM/DE_DOOR
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE        /SCWM/S_BO_TU_DOOR
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD door_assignment.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    DATA(tu) = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

    "clean up assignments - only one door should be assigned
    "(even in planned status, otherwise the staging bin does not update)
    DATA(doors) = me->tu_door->get_all_door_assignmnts( tu = tu ).
    DATA(lv_deleted) = abap_false.

    LOOP AT doors INTO DATA(door_assignment) WHERE start_actual IS INITIAL AND door <> door.
      DATA(lv_tabix) = sy-tabix.
      TRY.
          me->delete_door_assignment(
            EXPORTING
              tu_key  = tu_key
              door    = door_assignment-door ).
          DELETE doors WHERE door = door_assignment-door.
          lv_deleted = abap_true.

        CATCH zcx_ewm_wmm INTO DATA(deletion_failed).
          me->tu_action->unlock( tu = tu ).
          me->abort( exception = deletion_failed ).
      ENDTRY.
    ENDLOOP.

    IF lv_deleted IS NOT INITIAL.
      "reassignment after deletion is only possible when doing this...
      me->tu_action->save( commit = abap_true ).
      me->tu_action->unlock( tu = tu ).
      tu = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.
    ENDIF.

    "if the door is already assigned - no need to do anything
    LOOP AT doors INTO door_assignment WHERE ( start_actual IS INITIAL AND door = door )  "assigned but planned
      OR ( start_actual IS NOT INITIAL AND end_actual IS INITIAL ). "assigned and in progress on any door
      EXIT.
    ENDLOOP.
    IF sy-subrc EQ 0.
      me->tu_action->unlock( tu = tu ).
      RETURN.
    ENDIF.

*   assign door to this transportation unit
    TRY.
        result = me->tu_action->assign_to_door( tu     = tu
                                                door   = door ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(assignment_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = assignment_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_EWM_WMM_M_TU=>GET_INSTANCE
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* | [<-()] RESULT                         TYPE REF TO ZCL_EWM_WMM_M_TU
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_instance.

    result = NEW #( ).

    result->init( whno = whno ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->INIT
* +-------------------------------------------------------------------------------------------------+
* | [--->] WHNO                           TYPE        /SCWM/LGNUM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD init.

    me->whno = whno.
    me->busobj_manager = zcl_ewm_sr_bom=>get_instance( ).

    me->log_handler = zcl_ewm_log=>get_instance( whno = whno ).

    me->tu_action = zcl_ewm_tu_action=>get_instance( whno = me->whno ).

    me->tu_check = zcl_ewm_tu_check=>get_instance( whno           = me->whno
                                                   busobj_manager = me->busobj_manager ).

    me->tu_door = zcl_ewm_tu_door=>get_instance( whno           = me->whno
                                                 busobj_manager = me->busobj_manager ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->LOADING_COMPLETED
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD loading_completed.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

    IF ( me->tu_check->is_load_complete( tu = result ) = abap_true ).
      me->tu_action->unlock( tu = result ).
      RETURN."nothing to do
    ENDIF.

    TRY.
        me->tu_action->set_load_complete( tu = result ).
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(load_compl_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = load_compl_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->LOAD
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE        /SCWM/DE_EX_TU_HU_COUNTER
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD load.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   PREPARE Application log
    DATA(log) = log_handler->create_log( as_local = abap_true ).
    log_handler->set_active_log( log = log ).
    me->log_handler->set_subobject( subobject = wmegc_apl_subob_whs_task ).

*   GET Transportation Unit
    DATA(transportation_unit) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   SET Application log ID
    me->log_handler->set_external_id( id = me->get_tu_log_id( transportation_unit = transportation_unit ) ).

*   CONFIRM All open HU Warehouse Tasks
    DATA(tu_loading) = zcl_ewm_tu_load=>get_instance( whno = me->whno ).
    TRY.
        result = tu_loading->confirm_open_whse_tasks( transportation_unit = transportation_unit
                                                      log                 = log
                                                      commit_work         = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(loading_failed).
        me->abort( exception = loading_failed ).
    ENDTRY.

*   SAVE & Display Application Log
    me->save_and_display_log( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->READ_AND_LOCK
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_NUM                         TYPE        /SCWM/S_TU_SR_ACT_NUM
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD read_and_lock.

    DATA(tu) = zcl_ewm_wmm_q_tu_in=>get_instance( whno = me->whno )->get_transport_unit( key = CORRESPONDING #( tu_num ) ) ##ENH_OK.

    TRY.
        me->tu_action->lock( tu = tu ).
      CATCH zcx_ewm_sr INTO DATA(tu_is_locked).
        me->abort( exception = tu_is_locked ).
    ENDTRY.

    result = tu.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->READ
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_NUM                         TYPE        /SCWM/S_TU_SR_ACT_NUM
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD read.

    result = zcl_ewm_wmm_q_tu_in=>get_instance( whno = me->whno )->get_transport_unit( key = CORRESPONDING #( tu_num ) ) ##ENH_OK.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->RELEASE_WAVE_BY_TU
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD release_wave_by_tu.

    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   PREPARE Application log
    DATA(log) = NEW /scwm/cl_log( iv_lgnum  = me->whno
                                  iv_balobj = zif_ewm_log_c=>object_sr ).
    me->log_handler->set_active_log( log      = log
                                     object   = zif_ewm_log_c=>object_sr
                                     as_local = abap_true ).

*   GET Transportation Unit
    DATA(transportation_unit) = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   SET Application log ID
    me->log_handler->set_external_id( id = me->get_tu_log_id( transportation_unit = transportation_unit ) ).

*   READ Waves
    DATA(wave_query) = zcl_ewm_wave_query=>get_instance( whno = me->whno ).
    TRY.
        DATA(waves) = wave_query->get_wave_by_tu( tu_key = transportation_unit->get_num( ) ).
      CATCH zcx_ewm_wave INTO DATA(no_waves_found).
        me->abort( exception = no_waves_found ).
    ENDTRY.
    DELETE waves WHERE rdoccat <> wmegc_doccat_pdo.
    IF ( sy-subrc = 0 ).
      ASSERT ID zewm_wave CONDITION 1 = 0.
    ENDIF.

*   RELEASE Waves and create the product warehouse tasks
    DATA(wave_srv) = zcl_ewm_wave_action=>get_instance( whno = me->whno ).
    TRY.
        wave_srv->release_waves( doccat = wmegc_doccat_pdo
                                 waves  = CORRESPONDING /scwm/tt_wave_no( waves )
                                 log    = log ).
        wave_srv->save( commit = abap_true ).
      CATCH zcx_ewm_wave INTO DATA(wave_release_failed).
        me->abort( exception = wave_release_failed ).
    ENDTRY.

    me->save_and_display_log( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->SAVE_AND_DISPLAY_LOG
* +-------------------------------------------------------------------------------------------------+
* | [--->] COMMIT_WORK                    TYPE        ZEWM_COMMIT_WORK (default =ABAP_TRUE)
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD save_and_display_log.

    DATA(log) = me->log_handler->get_active_log( ).

    IF (     me->log_handler->is_local( log = log ) = abap_false
         OR lines( log->mp_protocol ) = 0 ).
      RETURN."skip
    ELSEIF (  lines( log->mp_protocol ) = 1 ).
      DATA(message) = log->mp_protocol[ 1 ].
      MESSAGE ID message-id TYPE zif_ewm_msg_c=>success NUMBER message-number
        WITH message-message_v1 message-message_v2 message-message_v3 message-message_v4
        DISPLAY LIKE message-type.
      RETURN.
    ENDIF.

    me->log_handler->save_log( commit = commit_work ).
    me->log_handler->display_log_popup( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->GET_TU_LOG_ID
* +-------------------------------------------------------------------------------------------------+
* | [--->] TRANSPORTATION_UNIT            TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<-()] RESULT                         TYPE        BALNREXT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_tu_log_id.

    result = |{ me->whno } { transportation_unit->get_num_ext( )-tu_num } { transportation_unit->get_num_ext( )-tu_num_ext }|.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->ABORT
* +-------------------------------------------------------------------------------------------------+
* | [--->] EXCEPTION                      TYPE REF TO ZCX_EWM(optional)
* | [--->] USE_SYMSG                      TYPE        ABAP_BOOL(optional)
* | [--->] SR_ERROR                       TYPE REF TO /SCWM/CX_SR_ERROR(optional)
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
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


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->PRINT_CTRL_SLIP
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD print_ctrl_slip.

*   read tu
    result = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   READ deliveries
    TRY.
        result->get_tu_dlv(
          EXPORTING
            iv_direct_asgn_only   = abap_false
            iv_check_cross_hu     = abap_true
            iv_delete_duplicates  = abap_true
            iv_completness_check  = abap_false
            iv_dlv_data_retrieval = abap_false
            iv_gr_hu              = abap_false
          IMPORTING
            et_bo_tu_dlv_dlv      = DATA(tu_dlvs) ).
      CATCH /scwm/cx_sr_error INTO DATA(no_dlv_found).
        me->abort( sr_error = no_dlv_found ).
    ENDTRY.
    IF ( lines( tu_dlvs ) = 0 ).
      MESSAGE e053 WITH result->get_num_ext( )-tu_num_ext INTO DATA(no_dlvs) ##NEEDED.
      me->abort( use_symsg = abap_true ).
    ENDIF.

*   GET print language
    DATA(whno_param) = zcl_ewm_whno_data=>get_instance( whno = me->whno ).
    TRY.
        DATA(language) = whno_param->get_dflt_language( ).
      CATCH zcx_ewm.
        language = sy-langu.
    ENDTRY.

*   PRINT control slips
    DATA(ctrl_slip_ewm) = zcl_ewm_doc_ctrl_slip_ewm=>get_instance( whno = me->whno ).

    LOOP AT tu_dlvs REFERENCE INTO DATA(tu_dlv).

*     DET printer
      DATA(det_printer) = zcl_ewm_det_printer=>get_instance( whno = me->whno ).
      TRY.
          DATA(printer) = det_printer->determine_by_dlv( form_name = zif_ewm_doc_control_slip_c=>form
                                                         docid     = tu_dlv->docid ).
        CATCH zcx_ewm_print_ctrl ##NO_HANDLER. " manual input
      ENDTRY.

*     PRINT
      TRY.
          ctrl_slip_ewm->print_by_docid( docid     = tu_dlv->docid
                                         printer   = CONV #( printer )
                                         no_dialog = abap_false ).
        CATCH zcx_ewm_print_doc INTO DATA(print_failed).
          me->abort( exception = print_failed ).
      ENDTRY.

    ENDLOOP.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->PRINT_TRUCK_CHECK
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD print_truck_check.

*   READ tu
    result = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   DETERMINE printer
    DATA(det_printer) = zcl_ewm_det_printer=>get_instance( whno = me->whno ).
    TRY.
        DATA(printer) = det_printer->determine_by_tu( form_name = zif_ewm_pr_doc_trk_chk_c=>form
                                                      tu        = result ).
      CATCH zcx_ewm_print_ctrl ##NO_HANDLER. " manual input
    ENDTRY.

*   GET print language
    DATA(whno_param) = zcl_ewm_whno_data=>get_instance( whno = me->whno ).
    TRY.
        DATA(language) = whno_param->get_dflt_language( ).
      CATCH zcx_ewm.
        language = sy-langu.
    ENDTRY.

*   PRINT
    DATA(print) = zcl_ewm_doc_trk_chk_ewm=>get_instance( whno = me->whno ).
    TRY.
        print->print_by_tu(
          EXPORTING
            tu        = tu_key
            language  = language
            printer   = CONV #( printer )
            copies    = 2
            no_dialog = abap_true ).
      CATCH zcx_ewm_print_doc INTO DATA(print_failed).
        me->abort( exception = print_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->ARRIVAL_AT_DOOR_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD arrival_at_door_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_arrival.
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_arrival.
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup(
          EXPORTING
            step       = step
            tu         = tu
            save       = save
          IMPORTING
            arrival_ts = arrival_ts ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->CHECK_OUT_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_out_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_check_out.
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_check_out.
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup(
          EXPORTING
            step       = step
            tu         = tu
            save       = save
          IMPORTING
            arrival_ts = arrival_ts ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->DEPARTURE_FROM_DOOR_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<---] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<---] ARRIVAL_TS                     TYPE        /SCMB/DE_SR_ACT_START_ACTUAL
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD departure_from_door_data.

    CLEAR tu.
    CLEAR arrival_ts.

*   CLEANUP
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    tu = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET direction
    IF ( tu->get_sr_act_dir( ) = wmesr_sr_act_dir_inb ).
      DATA(step) = zif_ewm_tu_truck_checks_c=>wmm_gr_departure.
    ELSE.
      step = zif_ewm_tu_truck_checks_c=>wmm_gi_departure.
    ENDIF.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_values_with_popup( step = step
                                         tu   = tu
                                         save = save ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->SET_ALL_CHECKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [--->] SAVE                           TYPE        ABAP_BOOLEAN (default =ABAP_FALSE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_all_checks.

*   cleanup
    IF ( cleanup = abap_true ).
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ tu
    result = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   SHOW popup
    DATA(tu_check) = zcl_ewm_tu_truck_checks=>get_instance( whno      = me->whno
                                                            tu_action = tu_action ).
    TRY.
        tu_check->set_all_values_with_popup( tu   = result
                                             save = save ).
      CATCH zcx_ewm_sr INTO DATA(check_popup_failed).
        me->tu_action->unlock( tu = result ).
        me->abort( exception = check_popup_failed ).
    ENDTRY.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_EWM_WMM_M_TU->SPLIT_BY_LOADED_HUS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] CLEANUP                        TYPE        ABAP_BOOLEAN (default =ABAP_TRUE)
* | [<-()] RESULT                         TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD split_by_loaded_hus.

*   CLEANUP EWM buffers
    IF cleanup = abap_true.
      /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    ENDIF.

*   READ Transportation Unit WITHOUT lock - only for the pre-checks
*   .the WT cancellation commits and resets the EWM buffers (incl. the BO instance),
*   .therefore the TU is locked for the split only after the cancellation
    result = me->read( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   CHECK TU already departed or not docked at a door -> nothing to do
    IF me->is_split_relevant( tu = result ) = abap_false.
      RETURN.
    ENDIF.

*   CHECK Direct delivery assignment exists (read only) - BEFORE the irreversible cancellation
*   .no direct assignment -> nothing to split -> no cancellation either (E017)
    me->check_direct_dlv_assignment( tu_key = tu_key
                                     tu     = result ).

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

*   CANCEL All open loading Warehouse Tasks of this TU - all or nothing (own LUW with commit)
    me->cancel_loading_whse_tasks( tu  = result
                                   log = log ).

*   REFRESH EWM buffers after the WT commit and READ the TU again - now WITH lock for the split
    /scwm/cl_tm=>cleanup( iv_lgnum = me->whno ).
    result = me->read_and_lock( tu_num = CORRESPONDING #( tu_key ) ) ##ENH_OK.

*   GET External TU number before the split saves (used for the success message)
    DATA(tu_num_ext) = result->get_num_ext( )-tu_num_ext.

*   SPLIT Remove the direct delivery assignments, save and unlock the TU
    me->remove_direct_dlv_assignments( tu_key = tu_key
                                       tu     = result ).

*   LOG Split done (same message as the monitor status message)
*   .with cancellation message -> popup; without cancellation -> status message only
    MESSAGE s057(zewm_wmm_methods) WITH tu_num_ext INTO DATA(split_done) ##NEEDED.
    me->add_symsg_to_log( ).

*   SAVE & DISPLAY Application log (cancellation + split)
    me->save_and_display_log( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->IS_SPLIT_RELEVANT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [<-()] RESULT                         TYPE        ABAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_split_relevant.

    result = abap_false.

*   CHECK TU already departed from door -> not relevant
    IF me->tu_check->is_departed_from_door( tu = tu ) = abap_true.
      RETURN.
    ENDIF.

*   CHECK TU is docked at a door (active door) -> otherwise not relevant
    TRY.
        me->tu_door->get_active_door( tu = tu ).
      CATCH zcx_ewm_sr.
        RETURN.
    ENDTRY.

    result = abap_true.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->CHECK_DIRECT_DLV_ASSIGNMENT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD check_direct_dlv_assignment.

*   READ Direct delivery assignments of the TU (read only, no lock)
    TRY.
        DATA(has_direct_dlv) = me->has_direct_dlv_assignment( tu_key = tu_key ).
      CATCH /scwm/cx_sr_error.
        MESSAGE e001(zewm_sr) WITH tu_key-tu_num INTO DATA(dlv_read_failed) ##NEEDED.
        RAISE EXCEPTION TYPE zcx_ewm_wmm
          USING MESSAGE.
    ENDTRY.

*   CHECK No direct assignment -> nothing to split -> no cancellation either
    IF has_direct_dlv = abap_false.
      MESSAGE e017(zewm_warehouse_task) WITH tu->get_num_ext( )-tu_num_ext INTO DATA(no_direct_dlv) ##NEEDED.
      RAISE EXCEPTION TYPE zcx_ewm_wmm
        USING MESSAGE.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->CANCEL_LOADING_WHSE_TASKS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [--->] LOG                            TYPE REF TO /SCWM/CL_LOG
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD cancel_loading_whse_tasks.

*   GET External TU number now - the cancellation commits and resets the EWM buffers (incl. the BO instance)
    DATA(tu_num_ext) = tu->get_num_ext( )-tu_num_ext.

*   CANCEL All open loading Warehouse Tasks of this TU - all or nothing
*   .if one WT fails, no WT is cancelled and the split is aborted
*   .ABORT = rollback + cleanup + exception into log + log popup + raise ZCX_EWM_WMM
*   .no open loading WT -> nothing cancelled (result 0), the split continues
    DATA(tu_loading) = zcl_ewm_tu_load=>get_instance( whno = me->whno ).
    TRY.
        DATA(cancelled_count) = tu_loading->cancel_open_whse_tasks( transportation_unit = tu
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

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->REMOVE_DIRECT_DLV_ASSIGNMENTS
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [--->] TU                             TYPE REF TO /SCWM/CL_SR_BO_TU
* | [!CX!] ZCX_EWM_WMM
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD remove_direct_dlv_assignments.

*   READ Direct delivery assignments again - now under lock (data may have changed meanwhile)
    TRY.
        DATA(bo_tu) = /scwm/cl_sr_bom=>get_instance(
                        )->get_bo_tu_by_key( is_tu_sr_act_num = CORRESPONDING #( tu_key ) ).

        bo_tu->get_tu_dlv( IMPORTING et_bo_tu_dlv = DATA(tu_deliveries) ).

      CATCH /scwm/cx_sr_error.
        me->tu_action->unlock( tu = tu ).
        MESSAGE e001(zewm_sr) WITH tu_key-tu_num INTO DATA(dlv_read_failed) ##NEEDED.
        me->abort( use_symsg = abap_true ).
    ENDTRY.

*   CHECK Direct assignment removed meanwhile -> split not possible (cancellation already posted)
    IF NOT line_exists( tu_deliveries[ doccat = wmegc_doccat_pdo ] ).
      me->tu_action->unlock( tu = tu ).
      MESSAGE e017(zewm_warehouse_task) WITH tu->get_num_ext( )-tu_num_ext INTO DATA(no_direct_dlv) ##NEEDED.
      me->abort( use_symsg = abap_true ).
    ENDIF.

*   REMOVE Direct assignment per outbound delivery order
*   .the loaded HUs stay assigned to the TU, so the later goods issue only hits the
*   .actually loaded part (the delivery split itself is done by the standard at goods issue)
    LOOP AT tu_deliveries REFERENCE INTO DATA(tu_delivery)
         WHERE doccat = wmegc_doccat_pdo.
      TRY.
          me->tu_action->remove_dlv_from_to( tu       = tu
                                             delivery = tu_delivery->docid
                                             doccat   = wmegc_doccat_pdo ).
        CATCH zcx_ewm_sr INTO DATA(remove_error).
          me->tu_action->unlock( tu = tu ).
          me->abort( exception = remove_error ).
      ENDTRY.
    ENDLOOP.

*   SAVE Assignment changes
    TRY.
        me->tu_action->save( commit = abap_true ).
      CATCH zcx_ewm_sr INTO DATA(save_error).
        me->tu_action->unlock( tu = tu ).
        me->abort( exception = save_error ).
    ENDTRY.

*   UNLOCK Transportation Unit
    me->tu_action->unlock( tu = tu ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->HAS_DIRECT_DLV_ASSIGNMENT
* +-------------------------------------------------------------------------------------------------+
* | [--->] TU_KEY                         TYPE        ZEWM_S_SR_TU_NUM_EXT
* | [<-()] RESULT                         TYPE        ABAP_BOOL
* | [!CX!] /SCWM/CX_SR_ERROR
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD has_direct_dlv_assignment.

*   READ All delivery assignments of the TU (read only, no lock)
    DATA(bo_tu) = /scwm/cl_sr_bom=>get_instance( )->get_bo_tu_by_key( is_tu_sr_act_num = CORRESPONDING #( tu_key ) ).
    bo_tu->get_tu_dlv( IMPORTING et_bo_tu_dlv = DATA(tu_deliveries) ).

*   CHECK At least one direct assignment of an outbound delivery order
    result = xsdbool( line_exists( tu_deliveries[ doccat = wmegc_doccat_pdo ] ) ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Protected Method ZCL_EWM_WMM_M_TU->ADD_SYMSG_TO_LOG
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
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
ENDCLASS.
