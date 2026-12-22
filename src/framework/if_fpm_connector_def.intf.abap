INTERFACE if_fpm_connector_def PUBLIC.
* Wire model connector, access from the FPM framework.
* Members per sapdatasheet.org/abap/clas/if_fpm_connector_def.html.
* Not provided: GET_PARAMETER_LIST, GET_PARAMETER_VALUE_SET and INITIALIZE,
* whose table types FPM_T_PARAMETER_DEF, FPM_T_PARAMETER_VALUE_SET and
* FPM_T_PARAMETER_VALUE are not published

  CLASS-DATA sv_namespace TYPE fpm_model_namespace.
  DATA mv_wire_label TYPE string.

  METHODS set_input
    IMPORTING
      io_input TYPE REF TO object.

ENDINTERFACE.
