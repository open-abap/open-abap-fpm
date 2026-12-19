INTERFACE if_fpm_guibb_list PUBLIC.

  INTERFACES if_fpm_guibb.

  CONSTANTS gc_event_par_row TYPE string VALUE 'FPM_GUIBB_LIST_INDEX'.
  CONSTANTS gc_fpm_event_on_lead_sel TYPE fpm_event_id VALUE 'FPM_GUIBB_LIST_ON_LEAD_SELECTI'.
  CONSTANTS gc_guibb_list_on_cell_action TYPE fpm_event_id VALUE 'FPM_GUIBB_LIST_CELL_ACTION'.

  DATA mv_is_first_round TYPE boolean.

  METHODS check_config
    IMPORTING
      io_layout_config TYPE REF TO if_fpm_guibb_list_config
    EXPORTING
      et_messages      TYPE fpmgb_t_messages.

  METHODS flush
    IMPORTING
      it_change_log   TYPE fpmgb_t_changelog
      it_data         TYPE REF TO data
      iv_old_lead_sel TYPE i
      iv_new_lead_sel TYPE i.

  METHODS get_data
    IMPORTING
      iv_eventid                TYPE REF TO cl_fpm_event
      it_selected_fields        TYPE fpmgb_t_selected_fields
      iv_raised_by_own_ui       TYPE boole_d
      iv_visible_rows           TYPE i
      iv_edit_mode              TYPE fpm_edit_mode
      io_extended_ctrl          TYPE REF TO if_fpm_list_ats_ext_ctrl
    EXPORTING
      et_messages               TYPE fpmgb_t_messages
      ev_data_changed           TYPE boole_d
      ev_field_usage_changed    TYPE boole_d
      ev_action_usage_changed   TYPE boole_d
      ev_selected_lines_changed TYPE boole_d
      ev_dnd_attr_changed       TYPE boole_d
      eo_itab_change_log        TYPE REF TO if_salv_itab_change_log
    CHANGING
      ct_data                   TYPE data
      ct_field_usage            TYPE fpmgb_t_fieldusage
      ct_action_usage           TYPE fpmgb_t_actionusage
      ct_selected_lines         TYPE rstabixtab
      cv_lead_index             TYPE sytabix
      cv_first_visible_row      TYPE i
      cs_additional_info        TYPE fpmgb_s_additional_info
      ct_dnd_attributes         TYPE fpmgb_t_dnd_definition.

  METHODS get_default_config
    IMPORTING
      io_layout_config TYPE REF TO if_fpm_guibb_list_config.

  METHODS get_definition
    EXPORTING
      es_message               TYPE fpmgb_s_t100_message
      VALUE(eo_field_catalog)  TYPE REF TO cl_abap_tabledescr
      et_field_description     TYPE fpmgb_t_listfield_descr
      et_action_definition     TYPE fpmgb_t_actiondef
      et_special_groups        TYPE fpmgb_t_special_groups
      es_options               TYPE fpmgb_s_list_options
      ev_additional_error_info TYPE doku_obj
      et_dnd_definition        TYPE fpmgb_t_dnd_definition
      et_row_actions           TYPE fpmgb_t_row_action.

  METHODS process_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      iv_raised_by_own_ui TYPE boole_d
      iv_lead_index       TYPE sytabix
      iv_event_index      TYPE sytabix
      it_selected_lines   TYPE rstabixtab
      io_ui_info          TYPE REF TO if_fpm_list_ats_ui_info
    EXPORTING
      ev_result           TYPE fpm_event_result
      et_messages         TYPE fpmgb_t_messages.

ENDINTERFACE.
