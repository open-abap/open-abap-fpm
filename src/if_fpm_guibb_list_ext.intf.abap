INTERFACE if_fpm_guibb_list_ext PUBLIC.

  METHODS after_failed_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui TYPE boole_d.

  METHODS before_dispatch_event
    IMPORTING
      io_event      TYPE REF TO cl_fpm_event
      it_change_log TYPE fpmgb_t_changelog
      it_data       TYPE REF TO data.

  METHODS needs_confirmation
    IMPORTING
      io_event                TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui     TYPE boole_d
    EXPORTING
      eo_confirmation_request TYPE REF TO cl_fpm_confirmation_request.

ENDINTERFACE.
