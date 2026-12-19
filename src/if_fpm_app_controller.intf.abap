INTERFACE if_fpm_app_controller PUBLIC.

  METHODS after_after_failed_event
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS after_flush
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS after_needs_confirmation
    IMPORTING
      io_event                 TYPE REF TO cl_fpm_event
      it_uibbs                 TYPE fpm_t_uibb_components
    CHANGING
      ct_confirmation_requests TYPE fpm_t_confirmation_requests.

  METHODS after_process_before_output
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS after_process_event
    IMPORTING
      io_event  TYPE REF TO cl_fpm_event
      it_uibbs  TYPE fpm_t_uibb_components
    CHANGING
      cv_result TYPE fpm_event_result.

  METHODS before_after_failed_event
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS before_flush
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS before_needs_confirmation
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS before_process_before_output
    IMPORTING
      io_event TYPE REF TO cl_fpm_event
      it_uibbs TYPE fpm_t_uibb_components.

  METHODS before_process_event
    IMPORTING
      io_event  TYPE REF TO cl_fpm_event
      it_uibbs  TYPE fpm_t_uibb_components
    EXPORTING
      ev_result TYPE fpm_event_result.

ENDINTERFACE.
