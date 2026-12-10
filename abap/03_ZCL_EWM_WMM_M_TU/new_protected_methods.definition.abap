    METHODS has_direct_dlv_assignment
      IMPORTING
        !tu_key       TYPE zewm_s_sr_tu_num_ext
      RETURNING
        VALUE(result) TYPE abap_bool
      RAISING
        /scwm/cx_sr_error .
    METHODS add_symsg_to_log .
