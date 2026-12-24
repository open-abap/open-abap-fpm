CLASS cl_fpm_parameter DEFINITION PUBLIC CREATE PUBLIC.
* Property bag implementing IF_FPM_PARAMETER.
* Storage layout per sapdatasheet.org/abap/clas/cl_fpm_parameter.html.
* Not provided: CREATE_BY_WDEVENT, TO_LPPARAM (their parameter types
* CL_WD_CUSTOM_EVENT and APB_LPD_T_PARAMS are not available)

  PUBLIC SECTION.
    INTERFACES if_fpm_parameter.

* IT_PARAMETER is APB_LPD_T_PARAMS in SAP, rows with the fields KEY and VALUE
    CLASS-METHODS create_by_lpparam
      IMPORTING
        it_parameter        TYPE ANY TABLE
      RETURNING
        VALUE(ro_parameter) TYPE REF TO if_fpm_parameter.

  PRIVATE SECTION.
    TYPES:
      BEGIN OF s_parameter,
        key   TYPE string,
        value TYPE REF TO data,
      END OF s_parameter.
    TYPES t_parameter TYPE HASHED TABLE OF s_parameter WITH UNIQUE KEY key.

    DATA mt_parameter TYPE t_parameter.
ENDCLASS.

CLASS cl_fpm_parameter IMPLEMENTATION.

  METHOD create_by_lpparam.
    DATA lv_key TYPE string.
    FIELD-SYMBOLS <ls_parameter> TYPE any.
    FIELD-SYMBOLS <lg_key> TYPE any.
    FIELD-SYMBOLS <lg_value> TYPE any.

    CREATE OBJECT ro_parameter TYPE cl_fpm_parameter.
    LOOP AT it_parameter ASSIGNING <ls_parameter>.
      ASSIGN COMPONENT 'KEY' OF STRUCTURE <ls_parameter> TO <lg_key>.
      ASSERT sy-subrc = 0.
      ASSIGN COMPONENT 'VALUE' OF STRUCTURE <ls_parameter> TO <lg_value>.
      ASSERT sy-subrc = 0.
      lv_key = <lg_key>.
      ro_parameter->set_value(
        iv_key   = lv_key
        iv_value = <lg_value> ).
    ENDLOOP.
  ENDMETHOD.

  METHOD if_fpm_parameter~delete_value.
    DELETE TABLE mt_parameter WITH TABLE KEY key = iv_key.
  ENDMETHOD.

  METHOD if_fpm_parameter~get_keys.
    DATA ls_parameter LIKE LINE OF mt_parameter.
    LOOP AT mt_parameter INTO ls_parameter.
      APPEND ls_parameter-key TO rt_keys.
    ENDLOOP.
  ENDMETHOD.

  METHOD if_fpm_parameter~get_value.
    DATA ls_parameter LIKE LINE OF mt_parameter.
    FIELD-SYMBOLS <lg_value> TYPE any.

    CLEAR er_value.
    IF ev_value IS SUPPLIED.
      CLEAR ev_value.
    ENDIF.

    READ TABLE mt_parameter INTO ls_parameter WITH TABLE KEY key = iv_key.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    er_value = ls_parameter-value.
    IF ev_value IS SUPPLIED AND ls_parameter-value IS BOUND.
      ASSIGN ls_parameter-value->* TO <lg_value>.
      ev_value = <lg_value>.
    ENDIF.
  ENDMETHOD.

  METHOD if_fpm_parameter~set_value.
    DATA ls_parameter LIKE LINE OF mt_parameter.
    FIELD-SYMBOLS <lg_value> TYPE any.

    ls_parameter-key = iv_key.
    IF ir_value IS SUPPLIED.
      ls_parameter-value = ir_value.
    ELSEIF iv_value IS SUPPLIED.
      CREATE DATA ls_parameter-value LIKE iv_value.
      ASSIGN ls_parameter-value->* TO <lg_value>.
      <lg_value> = iv_value.
    ENDIF.

    DELETE TABLE mt_parameter WITH TABLE KEY key = iv_key.
    INSERT ls_parameter INTO TABLE mt_parameter.
  ENDMETHOD.

ENDCLASS.
