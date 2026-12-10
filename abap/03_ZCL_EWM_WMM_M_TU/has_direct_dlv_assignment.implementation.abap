  METHOD has_direct_dlv_assignment.

*   READ All delivery assignments of the TU (read only, no lock)
    DATA(bo_tu) = /scwm/cl_sr_bom=>get_instance( )->get_bo_tu_by_key( is_tu_sr_act_num = CORRESPONDING #( tu_key ) ).
    bo_tu->get_tu_dlv( IMPORTING et_bo_tu_dlv = DATA(tu_deliveries) ).

*   CHECK At least one direct assignment of an outbound delivery order
    result = xsdbool( line_exists( tu_deliveries[ doccat = wmegc_doccat_pdo ] ) ).

  ENDMETHOD.
