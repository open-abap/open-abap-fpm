INTERFACE if_fpm_guibb_form_repeater PUBLIC.
  INTERFACES if_fpm_guibb.

  TYPES:
    BEGIN OF ty_s_swap_info,
      index TYPE i,
    END OF ty_s_swap_info.

  CONSTANTS gc_event_par_index TYPE string VALUE 'FPM_GUIBB_FORM_REP_INDEX'.

  METHODS check_config
    IMPORTING
      io_layout_config TYPE REF TO if_fpm_guibb_form_repeater_cfg
    EXPORTING
      et_message       TYPE fpmgb_t_messages.
  METHODS flush
    IMPORTING
      it_change_log TYPE fpmgb_t_changelog
      it_data       TYPE INDEX TABLE.
  METHODS get_data
    IMPORTING
      io_event                TYPE REF TO cl_fpm_event
      io_extended_ctrl        TYPE REF TO if_fpm_form_repeater_ext_ctrl
      it_selected_field       TYPE fpmgb_t_selected_fields
      iv_edit_mode            TYPE fpm_edit_mode
      iv_raised_by_own_ui     TYPE boole_d
    EXPORTING
      et_message              TYPE fpmgb_t_messages
      ev_action_usage_changed TYPE boole_d
      ev_data_changed         TYPE boole_d
      ev_field_usage_changed  TYPE boole_d
    CHANGING
      ct_action_usage         TYPE fpmgb_t_actionusage
      ct_data                 TYPE INDEX TABLE
      ct_field_usage          TYPE fpmgb_t_fieldusage.
  METHODS get_default_config
    IMPORTING
      io_layout_config TYPE REF TO if_fpm_guibb_form_repeater_cfg.
  METHODS get_definition
    EXPORTING
      eo_field_catalog         TYPE REF TO cl_abap_tabledescr
      es_message               TYPE fpmgb_s_t100_message
      es_options               TYPE fpmgb_s_form_repeater_options
      et_action_definition     TYPE fpmgb_t_actiondef
      et_dnd_definition        TYPE fpmgb_t_dnd_definition
      et_field_description     TYPE fpmgb_t_formrepfield_descr
      et_row_action            TYPE fpmgb_t_row_action
      et_special_group         TYPE fpmgb_t_special_groups
      ev_additional_error_info TYPE doku_obj.
  METHODS process_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui TYPE boole_d
    EXPORTING
      et_message          TYPE fpmgb_t_messages
      ev_result           TYPE fpm_event_result.
ENDINTERFACE.
