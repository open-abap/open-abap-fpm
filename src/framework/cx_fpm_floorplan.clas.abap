CLASS cx_fpm_floorplan DEFINITION PUBLIC INHERITING FROM cx_fpm CREATE PUBLIC.
* Superclass, attributes and constructor parameters per
* sapdatasheet.org/abap/clas/cx_fpm_floorplan.html. The 27 public text-ID
* constants are listed there without values and are therefore not provided

  PUBLIC SECTION.
    DATA access_key TYPE string.
    DATA configuration_id TYPE wdy_config_id.
    DATA configuration_type TYPE wdy_config_type.
    DATA connector TYPE c length 30.
    DATA error_text TYPE string.
    DATA id TYPE string.
    DATA mainview_id TYPE string.
    DATA method_name TYPE string.
    DATA substep_variant_id TYPE string.
    DATA subview_id TYPE string.
    DATA uibb_component TYPE string.
    DATA uibb_config_key TYPE string.
    DATA uibb_window TYPE string.
    DATA variant_id TYPE string.

    METHODS constructor
      IMPORTING
        textid             LIKE if_t100_message=>t100key OPTIONAL
        previous           LIKE previous OPTIONAL
        msgv1              TYPE symsgv OPTIONAL
        msgv2              TYPE symsgv OPTIONAL
        msgv3              TYPE symsgv OPTIONAL
        msgv4              TYPE symsgv OPTIONAL
        access_key         TYPE string OPTIONAL
        configuration_id   TYPE wdy_config_id OPTIONAL
        configuration_type TYPE wdy_config_type OPTIONAL
        connector          like connector OPTIONAL
        error_text         TYPE string OPTIONAL
        id                 TYPE string OPTIONAL
        mainview_id        TYPE string OPTIONAL
        method_name        TYPE string OPTIONAL
        substep_variant_id TYPE string OPTIONAL
        subview_id         TYPE string OPTIONAL
        uibb_component     TYPE string OPTIONAL
        uibb_config_key    TYPE string OPTIONAL
        uibb_window        TYPE string OPTIONAL
        variant_id         TYPE string OPTIONAL.
ENDCLASS.

CLASS cx_fpm_floorplan IMPLEMENTATION.

  METHOD constructor.
    super->constructor(
      textid   = textid
      previous = previous
      msgv1    = msgv1
      msgv2    = msgv2
      msgv3    = msgv3
      msgv4    = msgv4 ).
    me->access_key = access_key.
    me->configuration_id = configuration_id.
    me->configuration_type = configuration_type.
    me->connector = connector.
    me->error_text = error_text.
    me->id = id.
    me->mainview_id = mainview_id.
    me->method_name = method_name.
    me->substep_variant_id = substep_variant_id.
    me->subview_id = subview_id.
    me->uibb_component = uibb_component.
    me->uibb_config_key = uibb_config_key.
    me->uibb_window = uibb_window.
    me->variant_id = variant_id.
  ENDMETHOD.

ENDCLASS.
