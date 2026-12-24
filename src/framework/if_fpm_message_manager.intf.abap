INTERFACE if_fpm_message_manager PUBLIC.
* Members per sapdatasheet.org/abap/clas/if_fpm_message_manager.html.
* Not provided: the RAISE_* methods, the logpoint, message mapper and ALV
* constants, and the parameters IV_CATEGORY, IV_CONTEXT, IV_GENERALIZATION
* and IV_PARAMETERS.
* IO_COMPONENT is mandatory on the datasheet, but callers on newer releases
* leave it out when reporting messages

  CONSTANTS gc_default_fpm_view TYPE string VALUE 'FPM_WINDOW'.
  CONSTANTS gc_default_fpm_dialog_view TYPE string VALUE 'FPM_DIALOG_WINDOW'.

  CONSTANTS gc_life_visibility_automatic TYPE c LENGTH 9 VALUE 'AUTOMATIC'.
  CONSTANTS gc_life_visibility_aut_popup TYPE c LENGTH 9 VALUE 'AUT_POPUP'.
  CONSTANTS gc_life_visibility_manu_appl TYPE c LENGTH 9 VALUE 'MANU_APPL'.
  CONSTANTS gc_life_visibility_manu_cont TYPE c LENGTH 9 VALUE 'MANU_CONT'.
  CONSTANTS gc_life_visibility_manu_view TYPE c LENGTH 9 VALUE 'MANU_VIEW'.

  CONSTANTS gc_severity_error TYPE c LENGTH 3 VALUE 'ERR'.
  CONSTANTS gc_severity_success TYPE c LENGTH 3 VALUE 'SUC'.
  CONSTANTS gc_severity_warning TYPE c LENGTH 3 VALUE 'WRN'.

  METHODS clear_messages
    IMPORTING
      io_component       TYPE REF TO object
      iv_exclude_error   TYPE boole_d DEFAULT abap_false
      iv_exclude_success TYPE boole_d DEFAULT abap_false
      iv_exclude_warning TYPE boole_d DEFAULT abap_false.

  METHODS contains_messages
    IMPORTING
      iv_severity      TYPE csequence DEFAULT gc_severity_error
    RETURNING
      VALUE(rv_result) TYPE boole_d.

  METHODS report_bapiret2_message
    IMPORTING
      is_bapiret2                  TYPE bapiret2
      io_component                 TYPE REF TO object OPTIONAL
      io_controller                TYPE REF TO if_wd_controller OPTIONAL
      io_element                   TYPE REF TO if_wd_context_element OPTIONAL
      ir_message_user_data         TYPE REF TO data OPTIONAL
      is_enable_message_navigation TYPE abap_bool OPTIONAL
      is_navigation_allowed        TYPE boole_d OPTIONAL
      it_attributes                TYPE string_table OPTIONAL
      it_customizing_parameters    TYPE string_table OPTIONAL
      iv_attribute_name            TYPE string OPTIONAL
      iv_is_validation_independent TYPE boole_d OPTIONAL
      iv_lifetime                  TYPE csequence DEFAULT gc_life_visibility_automatic
      iv_message_index             TYPE i OPTIONAL
      iv_view                      TYPE string DEFAULT gc_default_fpm_view.

  METHODS report_message
    IMPORTING
      io_component                 TYPE REF TO object OPTIONAL
      iv_message_text              TYPE csequence
      io_controller                TYPE REF TO if_wd_controller OPTIONAL
      io_element                   TYPE REF TO if_wd_context_element OPTIONAL
      ir_message_user_data         TYPE REF TO data OPTIONAL
      is_enable_message_navigation TYPE abap_bool OPTIONAL
      is_navigation_allowed        TYPE boole_d OPTIONAL
      it_attributes                TYPE string_table OPTIONAL
      it_customizing_parameters    TYPE string_table OPTIONAL
      iv_attribute_name            TYPE string OPTIONAL
      iv_is_validation_independent TYPE boole_d OPTIONAL
      iv_lifetime                  TYPE csequence DEFAULT gc_life_visibility_automatic
      iv_message_index             TYPE i OPTIONAL
      iv_view                      TYPE string DEFAULT gc_default_fpm_view
      iv_severity                  TYPE csequence DEFAULT gc_severity_error.

  METHODS report_object_message
    IMPORTING
      io_component                 TYPE REF TO object OPTIONAL
      ir_message_object            TYPE REF TO if_message
      io_controller                TYPE REF TO if_wd_controller OPTIONAL
      io_element                   TYPE REF TO if_wd_context_element OPTIONAL
      ir_message_user_data         TYPE REF TO data OPTIONAL
      is_enable_message_navigation TYPE abap_bool OPTIONAL
      is_navigation_allowed        TYPE boole_d OPTIONAL
      it_attributes                TYPE string_table OPTIONAL
      it_customizing_parameters    TYPE string_table OPTIONAL
      iv_attribute_name            TYPE string OPTIONAL
      iv_is_validation_independent TYPE boole_d OPTIONAL
      iv_lifetime                  TYPE csequence DEFAULT gc_life_visibility_automatic
      iv_message_index             TYPE i OPTIONAL
      iv_view                      TYPE string DEFAULT gc_default_fpm_view
      iv_severity                  TYPE csequence DEFAULT gc_severity_error.

  METHODS report_t100_message
    IMPORTING
      io_component                 TYPE REF TO object OPTIONAL
      iv_msgid                     TYPE symsgid
      iv_msgno                     TYPE symsgno
      iv_parameter_1               TYPE symsgv OPTIONAL
      iv_parameter_2               TYPE symsgv OPTIONAL
      iv_parameter_3               TYPE symsgv OPTIONAL
      iv_parameter_4               TYPE symsgv OPTIONAL
      io_controller                TYPE REF TO if_wd_controller OPTIONAL
      io_element                   TYPE REF TO if_wd_context_element OPTIONAL
      ir_message_user_data         TYPE REF TO data OPTIONAL
      is_enable_message_navigation TYPE abap_bool OPTIONAL
      is_navigation_allowed        TYPE boole_d OPTIONAL
      it_attributes                TYPE string_table OPTIONAL
      it_customizing_parameters    TYPE string_table OPTIONAL
      iv_attribute_name            TYPE string OPTIONAL
      iv_is_validation_independent TYPE boole_d OPTIONAL
      iv_lifetime                  TYPE csequence DEFAULT gc_life_visibility_automatic
      iv_message_index             TYPE i OPTIONAL
      iv_view                      TYPE string DEFAULT gc_default_fpm_view
      iv_severity                  TYPE csequence DEFAULT gc_severity_error.

ENDINTERFACE.
