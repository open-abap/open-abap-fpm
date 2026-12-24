* Local test doubles used by ltcl_consumer_contract. They implement the
* repaired interfaces, so this include also checks that the interfaces are
* implementable as declared.
INTERFACE lif_connector_base.
* Mirrors how /BOFU/IF_FBI_CONNECTOR_BASE includes IF_FPM_CONNECTOR
  INTERFACES if_fpm_connector.
ENDINTERFACE.

CLASS ltcl_connector_double DEFINITION FOR TESTING FINAL.
  PUBLIC SECTION.
    INTERFACES lif_connector_base.
    DATA mv_rows_received TYPE i.
ENDCLASS.

CLASS ltcl_connector_double IMPLEMENTATION.
  METHOD if_fpm_connector_run~create_entity.
    FIELD-SYMBOLS <lt_rows> TYPE ANY TABLE.
    ASSIGN i_initial_data TO <lt_rows>.
    IF <lt_rows> IS ASSIGNED.
      mv_rows_received = lines( <lt_rows> ).
    ENDIF.
  ENDMETHOD.

  METHOD if_fpm_connector_run~get_output.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_connector_run~is_create_allowed.
    rv_allowed = abap_true.
  ENDMETHOD.

  METHOD if_fpm_connector_def~set_input.
    RETURN.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_fpm_double DEFINITION FOR TESTING FINAL.
  PUBLIC SECTION.
    INTERFACES if_fpm.
    DATA mt_raised TYPE STANDARD TABLE OF fpm_event_id WITH DEFAULT KEY.
ENDCLASS.

CLASS ltcl_fpm_double IMPLEMENTATION.
  METHOD if_fpm~attach_component_to_usage.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~disable_commit.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~display_error_page.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~get_instance_id.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~get_maximized_uibb.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~get_service.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~get_uibb_edit_mode.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~open_dialog_box.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~raise_event.
    APPEND io_event->mv_event_id TO mt_raised.
  ENDMETHOD.

  METHOD if_fpm~raise_event_by_id.
    APPEND iv_event_id TO mt_raised.
  ENDMETHOD.

  METHOD if_fpm~resume_event_processing.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm~set_application_title.
    RETURN.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_ovp_double DEFINITION FOR TESTING FINAL.
  PUBLIC SECTION.
    INTERFACES if_fpm_ovp.
    DATA mt_buttons TYPE if_fpm_ovp=>ty_t_toolbar_button.
    DATA mt_uibbs TYPE if_fpm_ovp=>ty_t_uibb.
    DATA mo_event TYPE REF TO cl_fpm_event.
ENDCLASS.

CLASS ltcl_ovp_double IMPLEMENTATION.
  METHOD if_fpm_ovp~change_application_parameters.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~change_content_area.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~change_toolbar_button.
    DELETE mt_buttons WHERE element_id = is_toolbar_button-element_id.
    APPEND is_toolbar_button TO mt_buttons.
  ENDMETHOD.

  METHOD if_fpm_ovp~change_uibb.
    APPEND is_uibb TO mt_uibbs.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_application_parameters.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_content_areas.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_current_content_area.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_event.
    ro_event = mo_event.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_toolbar_button.
    READ TABLE mt_buttons INTO es_toolbar_button WITH KEY element_id = iv_toolbar_element_id.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE cx_fpm_floorplan
        EXPORTING
          id = |{ iv_toolbar_element_id }|.
    ENDIF.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_toolbar_elements.
    RETURN.
  ENDMETHOD.

  METHOD if_fpm_ovp~get_uibbs.
    et_uibb = mt_uibbs.
  ENDMETHOD.

  METHOD if_fpm_ovp~remove_uibb.
    DELETE mt_uibbs WHERE fpm_primary_attribute = iv_primary_attribute.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_event DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS positional_id_creates_bag FOR TESTING RAISING cx_static_check.
    METHODS keeps_supplied_event_data FOR TESTING RAISING cx_static_check.
    METHODS flags_from_constructor FOR TESTING RAISING cx_static_check.
    METHODS source_uibb_from_instance_key FOR TESTING RAISING cx_static_check.
    METHODS create_by_id FOR TESTING RAISING cx_static_check.
    METHODS constant_values FOR TESTING RAISING cx_static_check.

ENDCLASS.

CLASS ltcl_event IMPLEMENTATION.

  METHOD positional_id_creates_bag.
    DATA lo_event TYPE REF TO cl_fpm_event.

    lo_event = NEW cl_fpm_event( 'MY_EVENT' ).

    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mv_event_id
      exp = 'MY_EVENT' ).
    cl_abap_unit_assert=>assert_bound( lo_event->mo_event_data ).
    cl_abap_unit_assert=>assert_initial( lo_event->mv_event_is_transactional ).
    cl_abap_unit_assert=>assert_initial( lo_event->mv_event_is_validating ).
    cl_abap_unit_assert=>assert_initial( lo_event->mv_event_adapts_context ).
  ENDMETHOD.

  METHOD keeps_supplied_event_data.
    DATA lo_data TYPE REF TO if_fpm_parameter.
    DATA lo_event TYPE REF TO cl_fpm_event.

    lo_data = NEW cl_fpm_parameter( ).
    lo_event = NEW cl_fpm_event(
      iv_event_id   = 'MY_EVENT'
      io_event_data = lo_data ).

    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mo_event_data
      exp = lo_data ).
  ENDMETHOD.

  METHOD flags_from_constructor.
    DATA lo_event TYPE REF TO cl_fpm_event.

    lo_event = NEW cl_fpm_event(
      iv_event_id         = 'MY_EVENT'
      iv_is_transactional = abap_true
      iv_is_validating    = abap_true
      iv_adapts_context   = abap_true ).

    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mv_event_is_transactional
      exp = abap_true ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mv_event_is_validating
      exp = abap_true ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mv_event_adapts_context
      exp = abap_true ).
  ENDMETHOD.

  METHOD source_uibb_from_instance_key.
    DATA ls_key TYPE fpm_s_uibb_instance_key.
    DATA lo_event TYPE REF TO cl_fpm_event.

    ls_key-component = 'COMP'.
    ls_key-config_id = 'CONFIG'.
    ls_key-config_type = '00'.
    ls_key-config_var = 'VAR'.
    ls_key-instance_id = 'INST'.

    lo_event = NEW cl_fpm_event(
      iv_event_id    = 'MY_EVENT'
      is_source_uibb = ls_key ).

    cl_abap_unit_assert=>assert_equals(
      act = lo_event->ms_source_uibb-component
      exp = 'COMP' ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->ms_source_uibb-config_id
      exp = 'CONFIG' ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->ms_source_uibb-config_var
      exp = 'VAR' ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->ms_source_uibb-instance_id
      exp = 'INST' ).
    cl_abap_unit_assert=>assert_initial( lo_event->ms_source_uibb-interface_view ).
  ENDMETHOD.

  METHOD create_by_id.
    DATA lo_data TYPE REF TO if_fpm_parameter.
    DATA lo_event TYPE REF TO cl_fpm_event.

    lo_event = cl_fpm_event=>create_by_id( cl_fpm_event=>gc_event_save ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mv_event_id
      exp = 'FPM_SAVE' ).
    cl_abap_unit_assert=>assert_bound( lo_event->mo_event_data ).

    lo_data = NEW cl_fpm_parameter( ).
    lo_event = cl_fpm_event=>create_by_id(
      iv_event_id   = 'MY_EVENT'
      io_event_data = lo_data ).
    cl_abap_unit_assert=>assert_equals(
      act = lo_event->mo_event_data
      exp = lo_data ).
  ENDMETHOD.

  METHOD constant_values.
* values the consumer compares against as literals
    cl_abap_unit_assert=>assert_equals(
      act = cl_fpm_event=>gc_event_edit
      exp = 'FPM_EDIT' ).
    cl_abap_unit_assert=>assert_equals(
      act = cl_fpm_event=>gc_event_cancel
      exp = 'FPM_CANCEL' ).
    cl_abap_unit_assert=>assert_equals(
      act = cl_fpm_event=>gc_event_change_content_area
      exp = 'FPM_CHANGE_CONTENT_AREA' ).
    cl_abap_unit_assert=>assert_equals(
      act = cl_fpm_event=>gc_event_close_dialog_box
      exp = 'FPM_CLOSE_DIALOG' ).
    cl_abap_unit_assert=>assert_equals(
      act = cl_fpm_event=>gc_event_param_source_uibb
      exp = 'SOURCE_UIBB' ).
  ENDMETHOD.

ENDCLASS.

* Replays call shapes found in the consumer application
CLASS ltcl_consumer_contract DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS event_data_on_new_event FOR TESTING RAISING cx_static_check.
    METHODS source_uibb_is_writable FOR TESTING RAISING cx_static_check.
    METHODS raise_through_if_fpm FOR TESTING RAISING cx_static_check.
    METHODS ovp_toolbar_button FOR TESTING RAISING cx_static_check.
    METHODS ovp_uibbs FOR TESTING RAISING cx_static_check.
    METHODS ovp_floorplan_exception FOR TESTING RAISING cx_static_check.
    METHODS connector_create_entity FOR TESTING RAISING cx_static_check.

ENDCLASS.

CLASS ltcl_consumer_contract IMPLEMENTATION.

  METHOD event_data_on_new_event.
    DATA lv_document_id TYPE string.
    DATA lo_event TYPE REF TO cl_fpm_event.

    lo_event = NEW cl_fpm_event( 'FPM_SET_NOTES_DETAIL' ).
    lo_event->mo_event_data->set_value(
      iv_key     = 'DOCUMENT_ID'
        iv_value = 'DOC1' ).

    lo_event->mo_event_data->get_value(
      EXPORTING
        iv_key   = 'DOCUMENT_ID'
      IMPORTING
        ev_value = lv_document_id ).

    cl_abap_unit_assert=>assert_equals(
      act = lv_document_id
      exp = 'DOC1' ).
  ENDMETHOD.

  METHOD source_uibb_is_writable.
    DATA ls_source_uibb TYPE cl_fpm_event=>ty_s_uibb_key.
    DATA ls_ovp_key TYPE if_fpm_ovp=>ty_s_uibb_key.
    DATA lo_event TYPE REF TO cl_fpm_event.

    ls_source_uibb-component = 'FPM_NOTES_WRAPPER'.
    lo_event = cl_fpm_event=>create_by_id( 'FPM_CLOSE_DIALOG' ).
    lo_event->ms_source_uibb = ls_source_uibb.
    ls_ovp_key = lo_event->ms_source_uibb.

    cl_abap_unit_assert=>assert_equals(
      act = ls_ovp_key-component
      exp = 'FPM_NOTES_WRAPPER' ).
  ENDMETHOD.

  METHOD raise_through_if_fpm.
    DATA lo_double TYPE REF TO ltcl_fpm_double.
    DATA lo_fpm TYPE REF TO if_fpm.
    DATA lo_parameters TYPE REF TO if_fpm_parameter.

    lo_double = NEW ltcl_fpm_double( ).
    lo_fpm = lo_double.
    lo_parameters = NEW cl_fpm_parameter( ).

    lo_fpm->raise_event( NEW cl_fpm_event( 'FPM_START' ) ).
    lo_fpm->raise_event( NEW cl_fpm_event(
      iv_is_transactional = abap_true
      io_event_data       = lo_parameters
      iv_event_id         = cl_fpm_event=>gc_event_save ) ).
    lo_fpm->raise_event_by_id( 'FPM_LEAVE_INITIAL_SCREEN' ).
    lo_fpm->raise_event_by_id(
      iv_event_id   = 'SHOW_EVENT_DETAILS'
      io_event_data = lo_parameters ).

    cl_abap_unit_assert=>assert_equals(
      act = lines( lo_double->mt_raised )
      exp = 4 ).
  ENDMETHOD.

  METHOD ovp_toolbar_button.
    DATA lo_double TYPE REF TO ltcl_ovp_double.
    DATA lo_ovp TYPE REF TO if_fpm_ovp.
    DATA ls_button TYPE if_fpm_ovp=>ty_s_toolbar_button.
    DATA ls_parameter LIKE LINE OF ls_button-event_parameters.

    lo_double = NEW ltcl_ovp_double( ).
    lo_ovp = lo_double.
    ls_button-element_id = 'FPM_EDIT_1'.
    ls_button-enabled = abap_true.
    ls_parameter-name = 'P'.
    ls_parameter-value = 'V'.
    APPEND ls_parameter TO ls_button-event_parameters.
    APPEND ls_button TO lo_double->mt_buttons.

    lo_ovp->get_toolbar_button(
      EXPORTING
        iv_toolbar_element_id = 'FPM_EDIT_1'
      IMPORTING
        es_toolbar_button     = ls_button ).
    ls_button-enabled = abap_false.
    lo_ovp->change_toolbar_button( ls_button ).

    lo_ovp->get_toolbar_button(
      EXPORTING
        iv_toolbar_element_id = 'FPM_EDIT_1'
        iv_content_area       = 'PAGE_1'
      IMPORTING
        es_toolbar_button     = ls_button ).
    cl_abap_unit_assert=>assert_initial( ls_button-enabled ).
    cl_abap_unit_assert=>assert_equals(
      act = lines( ls_button-event_parameters )
      exp = 1 ).
  ENDMETHOD.

  METHOD ovp_uibbs.
    DATA lo_ovp TYPE REF TO if_fpm_ovp.
    DATA ls_uibb TYPE if_fpm_ovp=>ty_s_uibb.
    DATA lt_uibb TYPE if_fpm_ovp=>ty_t_uibb.
    DATA ls_content_area TYPE if_fpm_ovp=>ty_s_content_area.
    DATA lt_content_area TYPE if_fpm_ovp=>ty_t_content_area.

    lo_ovp = NEW ltcl_ovp_double( ).
    ls_uibb-fpm_primary_attribute = 'UIBB_1'.
    ls_uibb-hidden = abap_true.
    lo_ovp->change_uibb( ls_uibb ).
    lo_ovp->get_uibbs( IMPORTING et_uibb = lt_uibb ).
    cl_abap_unit_assert=>assert_equals(
      act = lines( lt_uibb )
      exp = 1 ).

    lo_ovp->remove_uibb( 'UIBB_1' ).
    lo_ovp->get_uibbs(
      EXPORTING
        iv_content_area = 'PAGE_1'
      IMPORTING
        et_uibb         = lt_uibb ).
    cl_abap_unit_assert=>assert_initial( lt_uibb ).

    ls_content_area-id = 'PAGE_1'.
    APPEND ls_content_area TO lt_content_area.
    lo_ovp->change_content_area( ls_content_area ).
  ENDMETHOD.

  METHOD ovp_floorplan_exception.
    DATA lo_ovp TYPE REF TO if_fpm_ovp.
    DATA ls_button TYPE if_fpm_ovp=>ty_s_toolbar_button.
    DATA lx_error TYPE REF TO cx_fpm_floorplan.

    lo_ovp = NEW ltcl_ovp_double( ).
    TRY.
        lo_ovp->get_toolbar_button(
          EXPORTING
            iv_toolbar_element_id = 'UNKNOWN'
          IMPORTING
            es_toolbar_button     = ls_button ).
        cl_abap_unit_assert=>fail( 'exception expected' ).
      CATCH cx_fpm_floorplan INTO lx_error.
        cl_abap_unit_assert=>assert_equals(
          act = lx_error->id
          exp = 'UNKNOWN' ).
    ENDTRY.
  ENDMETHOD.

  METHOD connector_create_entity.
    DATA lo_double TYPE REF TO ltcl_connector_double.
    DATA lo_connector TYPE REF TO lif_connector_base.
    DATA lt_modification TYPE string_table.

    lo_double = NEW ltcl_connector_double( ).
    lo_connector = lo_double.
    APPEND 'row' TO lt_modification.

    lo_connector->if_fpm_connector~create_entity( lt_modification ).

    cl_abap_unit_assert=>assert_equals(
      act = lo_double->mv_rows_received
      exp = 1 ).
  ENDMETHOD.

ENDCLASS.
