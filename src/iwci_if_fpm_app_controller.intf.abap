INTERFACE iwci_if_fpm_app_controller PUBLIC.

  METHODS after_process_event
    IMPORTING
      io_event  TYPE REF TO cl_fpm_event
      it_uibbs  TYPE fpm_t_uibb_components
    CHANGING
      cv_result TYPE fpm_event_result.

ENDINTERFACE.
