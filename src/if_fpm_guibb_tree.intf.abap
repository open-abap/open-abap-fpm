INTERFACE if_fpm_guibb_tree PUBLIC.

  INTERFACES if_fpm_guibb.

  METHODS get_data
    IMPORTING
      io_event                  TYPE REF TO cl_fpm_event
      io_extended_ctrl          TYPE REF TO if_fpm_tree_ext_ctrl
      io_service_info           TYPE REF TO if_fpm_guibb_tree_service_info
      it_selected_fields        TYPE fpmgb_t_selected_fields
      iv_edit_mode              TYPE fpm_edit_mode
      iv_raised_by_own_ui       TYPE boole_d
      iv_visible_rows           TYPE i
    EXPORTING
      et_messages               TYPE fpmgb_t_messages
      ev_action_usage_changed   TYPE boole_d
      ev_data_changed           TYPE boole_d
      ev_dnd_attr_changed       TYPE boole_d
      ev_field_usage_changed    TYPE boole_d
      ev_selected_lines_changed TYPE boole_d
    CHANGING
      cs_tree_attributes        TYPE fpmgb_s_tree_attributes
      ct_action_usage           TYPE fpmgb_t_actionusage
      ct_data                   TYPE data
      ct_dnd_attributes         TYPE fpmgb_t_dnd_definition
      ct_field_usage            TYPE fpmgb_t_fieldusage
      ct_selected_lines         TYPE rstabixtab
      cv_first_visible_row      TYPE i
      cv_lead_index             TYPE sytabix.

  METHODS get_definition
    EXPORTING
      VALUE(eo_field_catalog)  TYPE REF TO cl_abap_tabledescr
      es_message               TYPE fpmgb_s_t100_message
      es_options               TYPE fpmgb_s_tree_options
      et_action_definition     TYPE fpmgb_t_actiondef
      et_dnd_definition        TYPE fpmgb_t_dnd_definition
      et_field_description     TYPE fpmgb_t_treefield_descr
      et_row_actions           TYPE fpmgb_t_row_action
      et_special_groups        TYPE fpmgb_t_special_groups
      ev_additional_error_info TYPE doku_obj.

  METHODS process_event
    IMPORTING
      io_event            TYPE REF TO cl_fpm_event
      it_selected_lines   TYPE rstabixtab
      iv_event_index      TYPE sytabix
      iv_lead_index       TYPE sytabix
      iv_raised_by_own_ui TYPE boole_d
    EXPORTING
      et_messages         TYPE fpmgb_t_messages
      ev_result           TYPE fpm_event_result.

ENDINTERFACE.
