    METHODS cancel_warehouse_tasks
      IMPORTING
        !warehouse_tasks TYPE /scwm/tt_ordim_o_int
        !commit_work     TYPE zewm_commit_work DEFAULT abap_false
        !log             TYPE REF TO /scwm/cl_log OPTIONAL
      RETURNING
        VALUE(result)    TYPE i
      RAISING
        zcx_ewm_warehouse_task.
