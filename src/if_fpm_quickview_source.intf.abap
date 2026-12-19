INTERFACE if_fpm_quickview_source PUBLIC.
  METHODS get_quickview_key
    IMPORTING
      is_quickview_key TYPE fpm_s_uibb_id
      is_record        TYPE any
      iv_field_name    TYPE name_komp
      iv_field_value   TYPE data
      iv_quickview_id  TYPE fpm_quickview_id
    EXPORTING
      er_key           TYPE REF TO data
      ev_quickview_id  TYPE fpm_quickview_id.
ENDINTERFACE.
