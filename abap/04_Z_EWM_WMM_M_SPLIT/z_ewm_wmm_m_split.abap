FUNCTION z_ewm_wmm_m_split.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_LGNUM) TYPE  /SCWM/LGNUM
*"     REFERENCE(IT_DATA) TYPE  ANY TABLE
*"  EXCEPTIONS
*"      ERROR
*"----------------------------------------------------------------------

  BREAK-POINT ID zewm_wmm.

  IF ( lines( it_data ) <> 1 ).
    MESSAGE e001(zewm_wmm_methods) RAISING error.
  ENDIF.

  DATA(tu_keys) = CORRESPONDING zewm_tt_sr_tu_num_ext( it_data ).
  DATA(tu_key) = tu_keys[ 1 ].

* split TU by loaded HUs (incl. cancellation of the open loading warehouse tasks)
  TRY.
      DATA(tu) = zcl_ewm_wmm_m_tu=>get_instance( whno = iv_lgnum )->split_by_loaded_hus( tu_key = tu_key ).
    CATCH zcx_ewm INTO DATA(split_error).
      DATA(ewm_exception) = split_error->get_originator( ).
      MESSAGE ewm_exception RAISING error.
  ENDTRY.

  MESSAGE s057(zewm_wmm_methods) WITH tu->get_num_ext( )-tu_num_ext.

ENDFUNCTION.
