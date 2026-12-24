INTERFACE if_fpm PUBLIC.
* Interface for accessing FPM functionality.
* Members per sapdatasheet.org/abap/clas/if_fpm.html. Members whose types are
* not available in open-abap are not provided (MO_ADAPTATION_MANAGER,
* MO_CONF_COMP_USAGE, TY_S_EVENT_QUEUE_ENTRY,
* TY_T_EVENT_QUEUE, GET_NAVIGATE_TO, GET_NAVIGATION,
* GET_RUNTIME_INFO, READ_EVENT_QUEUE, REGISTER_ASYNCHRONOUS_EVENT,
* SET_DIALOG_BUTTON_STATUS)

  DATA mo_app_parameter TYPE REF TO if_fpm_parameter.
  DATA mo_message_manager TYPE REF TO if_fpm_message_manager.
  DATA mv_edit_mode_supported TYPE abap_bool.
  DATA mv_is_dialog_mode TYPE fpm_dialog_state.

  METHODS attach_component_to_usage
    IMPORTING
      io_component_usage TYPE REF TO if_wd_component_usage
      iv_component_name  TYPE string
      is_config_key      TYPE wdy_config_key
      iv_instance_id     TYPE fpm_instance_id.

  METHODS disable_commit.

  METHODS display_error_page
    IMPORTING
      io_error_details TYPE REF TO if_fpm_error_details.

  METHODS get_instance_id
    IMPORTING
      io_component          TYPE REF TO if_wd_component
    RETURNING
      VALUE(rv_instance_id) TYPE fpm_instance_id.

  METHODS get_maximized_uibb
    RETURNING
      VALUE(rs_uibb_key) TYPE cl_fpm_event=>ty_s_uibb_key.

  METHODS get_service
    IMPORTING
      iv_service_key              TYPE fpm_service_key
    RETURNING
      VALUE(rr_service_interface) TYPE REF TO object.

  METHODS get_uibb_edit_mode
    IMPORTING
      is_uibb_instance_key TYPE fpm_s_uibb_instance_key
      iv_window_name       TYPE fpm_window_name
    RETURNING
      VALUE(rv_edit_mode)  TYPE fpm_edit_mode.

  METHODS open_dialog_box
    IMPORTING
      iv_dialog_box_id         TYPE fpm_dialog_window_id
      is_dialog_box_properties TYPE fpm_s_dialog_box_properties OPTIONAL
      io_event_data            TYPE REF TO if_fpm_parameter OPTIONAL
      iv_event_adapts_context  TYPE boole_d OPTIONAL.

  METHODS raise_event
    IMPORTING
      io_event TYPE REF TO cl_fpm_event.

  METHODS raise_event_by_id
    IMPORTING
      iv_event_id   TYPE fpm_event_id
      io_event_data TYPE REF TO if_fpm_parameter OPTIONAL.

  METHODS resume_event_processing
    IMPORTING
      iv_mode TYPE fpm_event_result.

  METHODS set_application_title
    IMPORTING
      iv_application_title TYPE string.

ENDINTERFACE.
