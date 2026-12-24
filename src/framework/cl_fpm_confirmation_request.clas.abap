CLASS cl_fpm_confirmation_request DEFINITION PUBLIC CREATE PUBLIC.
* Members per sapdatasheet.org/abap/clas/cl_fpm_confirmation_request.html.
* Not provided: GO_DATA_LOSS, EQUALS

  PUBLIC SECTION.
    DATA mt_confirmation_text TYPE string_table READ-ONLY.
    DATA mv_button_text_approve TYPE string READ-ONLY.
    DATA mv_button_text_reject TYPE string READ-ONLY.
    DATA mv_window_title TYPE string READ-ONLY.

    METHODS constructor
      IMPORTING
        it_confirmation_text   TYPE string_table
        iv_button_text_approve TYPE string OPTIONAL
        iv_button_text_reject  TYPE string OPTIONAL
        iv_window_title        TYPE string OPTIONAL.
ENDCLASS.

CLASS cl_fpm_confirmation_request IMPLEMENTATION.

  METHOD constructor.
    mt_confirmation_text = it_confirmation_text.
    mv_button_text_approve = iv_button_text_approve.
    mv_button_text_reject = iv_button_text_reject.
    mv_window_title = iv_window_title.
  ENDMETHOD.

ENDCLASS.
