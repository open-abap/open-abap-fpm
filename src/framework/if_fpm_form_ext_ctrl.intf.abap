INTERFACE if_fpm_form_ext_ctrl PUBLIC.
* Members per sapdatasheet.org/abap/clas/if_fpm_form_ext_ctrl.html.
* Not provided: GET_QUICKVIEW_INFORMATION

* In SAP these two types are in IF_FPM_GUIBB_ADV_FORM_TYPES, which is not
* available
  TYPES:
    BEGIN OF ty_s_configured_field,
      name         TYPE name_komp,
      type         TYPE c LENGTH 2,
      text         TYPE fpm_text,
      tooltip      TYPE fpm_tooltip,
      input_prompt TYPE string,
      label_text   TYPE fpm_text,
    END OF ty_s_configured_field.
  TYPES ty_t_configured_field TYPE SORTED TABLE OF ty_s_configured_field WITH NON-UNIQUE KEY name type.

  METHODS get_configured_fields
    IMPORTING
      iv_name  TYPE name_komp OPTIONAL
    EXPORTING
      et_field TYPE ty_t_configured_field.

  METHODS request_focus_on_action
    IMPORTING
      iv_event_id TYPE fpm_event_id.

  METHODS request_focus_on_field
    IMPORTING
      iv_name TYPE name_komp.

ENDINTERFACE.
