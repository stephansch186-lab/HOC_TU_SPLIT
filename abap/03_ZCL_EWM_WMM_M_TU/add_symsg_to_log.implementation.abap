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
