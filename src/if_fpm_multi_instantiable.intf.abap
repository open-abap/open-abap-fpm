INTERFACE if_fpm_multi_instantiable PUBLIC.
  METHODS fpm_initialize
    IMPORTING
      io_fpm TYPE REF TO if_fpm.
  METHODS fpm_is_multi_instantiable
    RETURNING
      VALUE(rv_is_multi_instantiable) TYPE abap_bool.
ENDINTERFACE.
