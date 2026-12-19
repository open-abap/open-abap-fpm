INTERFACE if_fpm_transaction PUBLIC.

  METHODS after_commit
    IMPORTING
      io_event TYPE REF TO cl_fpm_event.

  METHODS after_rejected_save
    IMPORTING
      io_event TYPE REF TO cl_fpm_event.

  METHODS check_before_save
    IMPORTING
      io_event    TYPE REF TO cl_fpm_event
    EXPORTING
      ev_rejected TYPE boole_d.

  METHODS save
    IMPORTING
      io_event    TYPE REF TO cl_fpm_event
    EXPORTING
      ev_rejected TYPE boole_d.

  METHODS supports_transaction_handling
    RETURNING
      VALUE(rv_value) TYPE wdy_boolean.

ENDINTERFACE.
