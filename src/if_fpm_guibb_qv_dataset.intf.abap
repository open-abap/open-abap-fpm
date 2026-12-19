INTERFACE if_fpm_guibb_qv_dataset PUBLIC.
  INTERFACES if_fpm_guibb.

  TYPES ys_field_description TYPE LINE OF fpm_t_qv_dataset_field_descr.
  TYPES yt_field_description TYPE fpm_t_qv_dataset_field_descr.

  CONSTANTS gc_event_par_index TYPE string VALUE 'FPM_GUIBB_QUICKVIEW_DATASET_INDEX'.

  METHODS check_config
    IMPORTING
      io_config  TYPE REF TO if_fpm_guibb_qv_dataset_config
    EXPORTING
      et_message TYPE fpmgb_t_messages.
  METHODS flush
    IMPORTING
      it_change_log TYPE fpmgb_t_changelog
      it_data       TYPE INDEX TABLE.
  METHODS get_data
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      io_extended_ctrl    TYPE REF TO if_fpm_qv_dataset_ext_ctrl
      it_selected_field   TYPE fpmgb_t_selected_fields
      iv_key              TYPE string
      iv_raised_by_own_ui TYPE boole_d
    EXPORTING
      et_message          TYPE fpmgb_t_messages
      ev_data_changed     TYPE boole_d
    CHANGING
      ct_data             TYPE INDEX TABLE.
  METHODS get_default_config
    IMPORTING
      io_config TYPE REF TO if_fpm_guibb_qv_dataset_config.
  METHODS get_definition
    EXPORTING
      eo_field_catalog     TYPE REF TO cl_abap_tabledescr
      es_message           TYPE fpmgb_s_t100_message
      et_field_description TYPE yt_field_description
      ev_stateless_enabled TYPE boole_d.
  METHODS process_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui TYPE boole_d
    EXPORTING
      et_message          TYPE fpmgb_t_messages
      ev_result           TYPE fpm_event_result.
ENDINTERFACE.
