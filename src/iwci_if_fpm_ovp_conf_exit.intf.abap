INTERFACE iwci_if_fpm_ovp_conf_exit PUBLIC.

  METHODS override_event_ovp
    IMPORTING
      io_ovp TYPE REF TO if_fpm_ovp.

ENDINTERFACE.
