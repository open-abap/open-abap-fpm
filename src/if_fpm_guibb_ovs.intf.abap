INTERFACE if_fpm_guibb_ovs PUBLIC.
  METHODS handle_phase_0
    IMPORTING
      io_ovs_callback TYPE REF TO if_wd_ovs
      iv_field_name   TYPE name_komp.
  METHODS handle_phase_1
    IMPORTING
      io_ovs_callback TYPE REF TO if_wd_ovs
      iv_field_name   TYPE name_komp.
  METHODS handle_phase_2
    IMPORTING
      io_ovs_callback TYPE REF TO if_wd_ovs
      iv_field_name   TYPE name_komp
      iv_index        TYPE i.
  METHODS handle_phase_3
    IMPORTING
      io_ovs_callback         TYPE REF TO if_wd_ovs
      iv_field_name           TYPE name_komp
      iv_wd_context_attr_name TYPE string
    EXPORTING
      eo_fpm_event            TYPE REF TO cl_fpm_event.
ENDINTERFACE.
