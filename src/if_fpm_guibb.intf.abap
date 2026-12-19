INTERFACE if_fpm_guibb PUBLIC.

  METHODS get_parameter_list
    RETURNING
      VALUE(rt_parameter_descr) TYPE fpmgb_t_param_descr.

  METHODS initialize
    IMPORTING
      it_parameter      TYPE fpmgb_t_param_value
      io_app_parameter  TYPE REF TO if_fpm_parameter
      iv_component_name TYPE fpm_component_name
      is_config_key     TYPE wdy_config_key
      iv_instance_id    TYPE fpm_instance_id.

ENDINTERFACE.
