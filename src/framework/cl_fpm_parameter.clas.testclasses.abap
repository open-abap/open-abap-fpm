CLASS ltcl_parameter DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO if_fpm_parameter.

    METHODS setup.
    METHODS value_round_trip FOR TESTING RAISING cx_static_check.
    METHODS value_is_copied FOR TESTING RAISING cx_static_check.
    METHODS reference_is_kept FOR TESTING RAISING cx_static_check.
    METHODS structure_value FOR TESTING RAISING cx_static_check.
    METHODS overwrite_key FOR TESTING RAISING cx_static_check.
    METHODS delete_value FOR TESTING RAISING cx_static_check.
    METHODS missing_key_clears FOR TESTING RAISING cx_static_check.
    METHODS create_by_lpparam FOR TESTING RAISING cx_static_check.

ENDCLASS.

CLASS ltcl_parameter IMPLEMENTATION.

  METHOD create_by_lpparam.
    TYPES:
      BEGIN OF ty_param,
        key   TYPE string,
        value TYPE string,
      END OF ty_param.
    DATA ls_param TYPE ty_param.
    DATA lt_params TYPE STANDARD TABLE OF ty_param WITH DEFAULT KEY.
    DATA lv_value TYPE string.

    ls_param-key = 'FIRST'.
    ls_param-value = 'one'.
    APPEND ls_param TO lt_params.
    ls_param-key = 'SECOND'.
    ls_param-value = 'two'.
    APPEND ls_param TO lt_params.

    mo_cut = cl_fpm_parameter=>create_by_lpparam( lt_params ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( mo_cut->get_keys( ) )
      exp = 2 ).
    mo_cut->get_value(
      EXPORTING
        iv_key   = 'FIRST'
      IMPORTING
        ev_value = lv_value ).
    cl_abap_unit_assert=>assert_equals(
      act = lv_value
      exp = 'one' ).
  ENDMETHOD.

  METHOD setup.
    CREATE OBJECT mo_cut TYPE cl_fpm_parameter.
  ENDMETHOD.

  METHOD value_round_trip.
    DATA lv_value TYPE string.
    DATA lr_value TYPE REF TO data.

    mo_cut->set_value(
      iv_key   = 'KEY'
      iv_value = 'hello' ).

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'KEY'
      IMPORTING
        ev_value = lv_value
        er_value = lr_value ).

    cl_abap_unit_assert=>assert_equals(
      act = lv_value
      exp = 'hello' ).
    cl_abap_unit_assert=>assert_bound( lr_value ).
  ENDMETHOD.

  METHOD value_is_copied.
    DATA lv_source TYPE i.
    DATA lv_result TYPE i.

    lv_source = 1.
    mo_cut->set_value(
      iv_key   = 'KEY'
      iv_value = lv_source ).
    lv_source = 2.

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'KEY'
      IMPORTING
        ev_value = lv_result ).

    cl_abap_unit_assert=>assert_equals(
      act = lv_result
      exp = 1 ).
  ENDMETHOD.

  METHOD reference_is_kept.
    DATA lr_in TYPE REF TO i.
    DATA lr_out TYPE REF TO data.
    DATA lv_result TYPE i.

    CREATE DATA lr_in.
    lr_in->* = 5.
    mo_cut->set_value(
      iv_key   = 'KEY'
      ir_value = lr_in ).

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'KEY'
      IMPORTING
        er_value = lr_out
        ev_value = lv_result ).

    cl_abap_unit_assert=>assert_equals(
      act = lr_out
      exp = lr_in ).
    cl_abap_unit_assert=>assert_equals(
      act = lv_result
      exp = 5 ).
  ENDMETHOD.

  METHOD structure_value.
    DATA ls_in TYPE cl_fpm_event=>ty_s_uibb_key.
    DATA ls_out TYPE cl_fpm_event=>ty_s_uibb_key.

    ls_in-component = 'COMP'.
    ls_in-config_id = 'CONFIG'.
    mo_cut->set_value(
      iv_key   = 'SOURCE_UIBB'
      iv_value = ls_in ).

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'SOURCE_UIBB'
      IMPORTING
        ev_value = ls_out ).

    cl_abap_unit_assert=>assert_equals(
      act = ls_out
      exp = ls_in ).
  ENDMETHOD.

  METHOD overwrite_key.
    DATA lv_value TYPE string.

    mo_cut->set_value(
      iv_key   = 'KEY'
      iv_value = 'first' ).
    mo_cut->set_value(
      iv_key   = 'KEY'
      iv_value = 'second' ).
    mo_cut->set_value(
      iv_key   = 'OTHER'
      iv_value = 'x' ).

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'KEY'
      IMPORTING
        ev_value = lv_value ).

    cl_abap_unit_assert=>assert_equals(
      act = lv_value
      exp = 'second' ).
    cl_abap_unit_assert=>assert_equals(
      act = lines( mo_cut->get_keys( ) )
      exp = 2 ).
  ENDMETHOD.

  METHOD delete_value.
    mo_cut->set_value(
      iv_key   = 'KEY'
      iv_value = 'x' ).
    mo_cut->delete_value( 'KEY' ).

    cl_abap_unit_assert=>assert_initial( mo_cut->get_keys( ) ).
  ENDMETHOD.

  METHOD missing_key_clears.
    DATA lv_value TYPE string.
    DATA lr_value TYPE REF TO data.

    lv_value = 'stale'.
    CREATE DATA lr_value TYPE i.

    mo_cut->get_value(
      EXPORTING
        iv_key   = 'NOPE'
      IMPORTING
        ev_value = lv_value
        er_value = lr_value ).

    cl_abap_unit_assert=>assert_initial( lv_value ).
    cl_abap_unit_assert=>assert_not_bound( lr_value ).
  ENDMETHOD.

ENDCLASS.
