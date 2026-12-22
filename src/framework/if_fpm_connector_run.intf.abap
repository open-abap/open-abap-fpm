INTERFACE if_fpm_connector_run PUBLIC.
* Wire model connector, runtime access from feeder models.
* Signatures per sapdatasheet.org/abap/clas/if_fpm_connector_run.html
* (the TYPE ANY / REF TO OBJECT typings are SAP's)

  METHODS create_entity
    IMPORTING
      i_initial_data   TYPE any
    RETURNING
      VALUE(ro_result) TYPE REF TO object.

  METHODS get_output
    IMPORTING
      i_filter_data    TYPE any
    RETURNING
      VALUE(ro_output) TYPE REF TO object.

  METHODS is_create_allowed
    IMPORTING
      i_initial_data    TYPE any
    RETURNING
      VALUE(rv_allowed) TYPE abap_bool.

ENDINTERFACE.
