INTERFACE if_fpm_guibb_form PUBLIC.

  INTERFACES if_fpm_guibb.

  METHODS check_config
    IMPORTING
      io_layout_config     TYPE REF TO if_fpm_guibb_form_config
      io_layout_config_gl2 TYPE REF TO if_fpm_guibb_form_cfg_gl2
    EXPORTING
      et_messages          TYPE fpmgb_t_messages.

  METHODS flush
    IMPORTING
      it_change_log TYPE fpmgb_t_changelog
      is_data       TYPE REF TO data.

  METHODS get_data
    IMPORTING
      io_event                TYPE REF TO cl_fpm_event
      it_selected_fields      TYPE fpmgb_t_selected_fields
      iv_raised_by_own_ui     TYPE boole_d
      iv_edit_mode            TYPE fpm_edit_mode OPTIONAL
      io_extended_ctrl        TYPE REF TO if_fpm_form_ext_ctrl OPTIONAL
    EXPORTING
      et_messages             TYPE fpmgb_t_messages
      ev_data_changed         TYPE boole_d
      ev_field_usage_changed  TYPE boole_d
      ev_action_usage_changed TYPE boole_d
    CHANGING
      cs_data                 TYPE data
      ct_field_usage          TYPE fpmgb_t_fieldusage
      ct_action_usage         TYPE fpmgb_t_actionusage.

  METHODS get_default_config
    IMPORTING
      io_layout_config     TYPE REF TO if_fpm_guibb_form_config
      io_layout_config_gl2 TYPE REF TO if_fpm_guibb_form_cfg_gl2.

  METHODS get_definition
    EXPORTING
      es_message               TYPE fpmgb_s_t100_message
      eo_field_catalog         TYPE REF TO cl_abap_structdescr
      et_field_description     TYPE fpmgb_t_formfield_descr
      et_action_definition     TYPE fpmgb_t_actiondef
      et_special_groups        TYPE fpmgb_t_special_groups
      es_options               TYPE fpmgb_s_form_options
      ev_additional_error_info TYPE doku_obj
      et_dnd_definition        TYPE fpmgb_t_dnd_definition.

  METHODS process_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui TYPE boole_d
    EXPORTING
      ev_result           TYPE fpm_event_result
      et_messages         TYPE fpmgb_t_messages.

ENDINTERFACE.
