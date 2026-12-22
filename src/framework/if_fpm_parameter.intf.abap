INTERFACE if_fpm_parameter PUBLIC.
* Property bag. Members per sapdatasheet.org/abap/clas/if_fpm_parameter.html

  TYPES t_keys TYPE STANDARD TABLE OF string WITH DEFAULT KEY.

  METHODS delete_value
    IMPORTING
      iv_key TYPE string.

  METHODS get_keys
    RETURNING
      VALUE(rt_keys) TYPE t_keys.

  METHODS get_value
    IMPORTING
      iv_key   TYPE string
    EXPORTING
      ev_value TYPE any
      er_value TYPE REF TO data.

  METHODS set_value
    IMPORTING
      iv_key   TYPE string
      iv_value TYPE any OPTIONAL
      ir_value TYPE REF TO data OPTIONAL.

ENDINTERFACE.
