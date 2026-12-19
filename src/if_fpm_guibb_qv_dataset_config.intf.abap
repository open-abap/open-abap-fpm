INTERFACE if_fpm_guibb_qv_dataset_config PUBLIC.
  TYPES:
    BEGIN OF ys_attribute,
      id                TYPE fpm_element_id,
      name              TYPE name_komp,
      display_type      TYPE fpmgb_display_type,
      index             TYPE fpm_index,
      header_text       TYPE wdy_conf_transl_text,
      technical         TYPE fpm_technical_field,
      attr_lpd_appl_key TYPE fpm_s_lpd_appl_key,
    END OF ys_attribute.
  TYPES:
    BEGIN OF ys_parameter,
      name  TYPE fpmgb_parameter_name,
      value TYPE fpmgb_parameter_value,
    END OF ys_parameter.
  TYPES yt_attribute TYPE STANDARD TABLE OF ys_attribute WITH KEY id.
  TYPES yt_parameter TYPE STANDARD TABLE OF ys_parameter WITH KEY name.

  METHODS add_attribute
    IMPORTING
      is_attribute TYPE ys_attribute.
  METHODS get_aria_landmark
    RETURNING
      VALUE(rv_aria_landmark) TYPE fpm_aria_landmark.
  METHODS get_attributes
    RETURNING
      VALUE(rt_attributes) TYPE yt_attribute.
  METHODS get_dataset_title
    RETURNING
      VALUE(rv_dataset_title) TYPE fpm_qv_dataset_title.
  METHODS get_parameters
    RETURNING
      VALUE(rt_parameter) TYPE yt_parameter.
  METHODS set_aria_landmark
    IMPORTING
      iv_aria_landmark TYPE fpm_aria_landmark.
  METHODS set_dataset_title
    IMPORTING
      iv_dataset_title TYPE fpm_qv_dataset_title.
ENDINTERFACE.
