INTERFACE if_fpm_guibb_form_rep_paging PUBLIC.
  METHODS is_active
    RETURNING
      VALUE(rv_is_active) TYPE boole_d.
  METHODS process_before_output
    IMPORTING
      io_event                  TYPE REF TO cl_fpm_event
      io_extended_ctrl          TYPE REF TO if_fpm_form_repeater_ext_ctrl
      it_selected_field         TYPE fpmgb_t_selected_fields
      iv_edit_mode              TYPE fpm_edit_mode
      iv_raised_by_own_ui       TYPE boole_d
    EXPORTING
      et_message                TYPE fpmgb_t_messages
      ev_action_usage_changed   TYPE boole_d
      ev_data_changed           TYPE boole_d
      ev_field_usage_changed    TYPE boole_d
      ev_total_count_of_records TYPE i
    CHANGING
      VALUE(ct_action_usage)    TYPE fpmgb_t_actionusage
      ct_field_usage            TYPE fpmgb_t_fieldusage.
  METHODS retrieve_page
    IMPORTING
      iv_from_index TYPE i
      iv_to_index   TYPE i
    EXPORTING
      et_data       TYPE INDEX TABLE.
ENDINTERFACE.
