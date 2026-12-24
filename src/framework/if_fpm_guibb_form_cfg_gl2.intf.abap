INTERFACE if_fpm_guibb_form_cfg_gl2 PUBLIC.
* Members per sapdatasheet.org/abap/clas/if_fpm_guibb_form_cfg_gl2.html, only
* those listed here are provided. The parameters are generic because
* IF_FPM_GUIBB_FORM_CFG_READ_GL2 is not available. In SAP all the methods are
* RAISING CX_FPM_CONFIGURATION, which is not available either.

  METHODS add_action
    IMPORTING
      is_action TYPE any.

  METHODS add_button
    IMPORTING
      is_button TYPE any.

  METHODS add_form_group
    IMPORTING
      is_form_group TYPE any.

  METHODS add_standard_element
    IMPORTING
      is_standard_element TYPE any.

* IV_CONDITIONAL_FORMAT_ENABLED is not on the datasheet, taken from callers
  METHODS set_form_attributes
    IMPORTING
      iv_title                      TYPE any OPTIONAL
      iv_layout_type                TYPE any OPTIONAL
      iv_minimum_form_column_width  TYPE any OPTIONAL
      iv_check_mandatory            TYPE any OPTIONAL
      iv_no_on_enter_after_f4       TYPE any OPTIONAL
      iv_instance_style             TYPE any OPTIONAL
      iv_aria_landmark              TYPE any OPTIONAL
      iv_drop_target_id             TYPE any OPTIONAL
      iv_ctxt_menu_id               TYPE any OPTIONAL
      iv_conditional_format_enabled TYPE any OPTIONAL.

ENDINTERFACE.
