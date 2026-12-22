INTERFACE if_fpm_connector PUBLIC.
* Connector for UIBB wiring: composition of IF_FPM_CONNECTOR_DEF and
* IF_FPM_CONNECTOR_RUN, exposing their components as aliases.
* Per sapdatasheet.org/abap/clas/if_fpm_connector.html

  INTERFACES if_fpm_connector_def.
  INTERFACES if_fpm_connector_run.

  ALIASES create_entity FOR if_fpm_connector_run~create_entity.
  ALIASES get_output FOR if_fpm_connector_run~get_output.
  ALIASES is_create_allowed FOR if_fpm_connector_run~is_create_allowed.
  ALIASES set_input FOR if_fpm_connector_def~set_input.
  ALIASES mv_wire_label FOR if_fpm_connector_def~mv_wire_label.
  ALIASES sv_namespace FOR if_fpm_connector_def~sv_namespace.

ENDINTERFACE.
