CLASS cl_fpm_event DEFINITION PUBLIC CREATE PUBLIC.
* FPM event. Public contract per sapdatasheet.org/abap/clas/cl_fpm_event.html

  PUBLIC SECTION.
    TYPES:
      BEGIN OF ty_s_uibb_key,
        component      TYPE fpm_component_name,
        interface_view TYPE fpm_view_name,
        config_id      TYPE wdy_config_id,
        config_type    TYPE wdy_config_type,
        config_var     TYPE wdy_config_var,
        instance_id    TYPE fpm_instance_id,
      END OF ty_s_uibb_key.

    CONSTANTS gc_event_adapt_context TYPE fpm_event_id VALUE 'FPM_ADAPT_CONTEXT'.
    CONSTANTS gc_event_adapt_context_local TYPE fpm_event_id VALUE 'FPM_ADAPT_CONTEXT_LOCAL'.
    CONSTANTS gc_event_ats_view_sel TYPE fpm_event_id VALUE 'FPM_ATS_VIEW_SEL'.
    CONSTANTS gc_event_back_to_main TYPE fpm_event_id VALUE 'FPM_BACK_TO_MAIN'.
    CONSTANTS gc_event_call_default_det_page TYPE fpm_event_id VALUE 'FPM_CALL_DEFAULT_DETAILS_PAGE'.
    CONSTANTS gc_event_call_default_ed_page TYPE fpm_event_id VALUE 'FPM_CALL_DEFAULT_EDIT_PAGE'.
    CONSTANTS gc_event_call_full_screen TYPE fpm_event_id VALUE 'FPM_CALL_FULL_SCREEN'.
    CONSTANTS gc_event_call_oif_conf_screen TYPE fpm_event_id VALUE 'FPM_CALL_OIF_CONF_SCREEN'.
    CONSTANTS gc_event_call_suboverview_page TYPE fpm_event_id VALUE 'FPM_CALL_SUBOVERVIEW_PAGE'.
    CONSTANTS gc_event_cancel TYPE fpm_event_id VALUE 'FPM_CANCEL'.
    CONSTANTS gc_event_change_content_area TYPE fpm_event_id VALUE 'FPM_CHANGE_CONTENT_AREA'.
    CONSTANTS gc_event_change_step TYPE fpm_event_id VALUE 'FPM_CHANGE_STEP'.
    CONSTANTS gc_event_chart_drilldown TYPE fpm_event_id VALUE 'FPM_CHART_DRILLDOWN'.
    CONSTANTS gc_event_chart_pers TYPE fpm_event_id VALUE 'FPM_CHART_P13N'.
    CONSTANTS gc_event_chart_select TYPE fpm_event_id VALUE 'FPM_CHART_SELECT'.
    CONSTANTS gc_event_chart_type TYPE fpm_event_id VALUE 'FPM_CHART_TYPE'.
    CONSTANTS gc_event_chart_zoomout TYPE fpm_event_id VALUE 'FPM_CHART_ZOOMOUT'.
    CONSTANTS gc_event_check TYPE fpm_event_id VALUE 'FPM_CHECK'.
    CONSTANTS gc_event_close TYPE fpm_event_id VALUE 'FPM_CLOSE'.
    CONSTANTS gc_event_close_dialog_box TYPE fpm_event_id VALUE 'FPM_CLOSE_DIALOG'.
    CONSTANTS gc_event_collapse_all TYPE fpm_event_id VALUE 'FPM_COLLAPSE_ALL'.
    CONSTANTS gc_event_create TYPE fpm_event_id VALUE 'FPM_CREATE'.
    CONSTANTS gc_event_delete_current_object TYPE fpm_event_id VALUE 'FPM_DELETE_CURRENT_OBJECT'.
    CONSTANTS gc_event_dialog_ok TYPE fpm_event_id VALUE 'FPM_DIALOG_OK'.
    CONSTANTS gc_event_done_and_back_to_main TYPE fpm_event_id VALUE 'FPM_DONE_AND_BACK_TO_MAIN'.
    CONSTANTS gc_event_drag_drop TYPE fpm_event_id VALUE 'FPM_DRAG_DROP'.
    CONSTANTS gc_event_drop_completed TYPE fpm_event_id VALUE 'FPM_DROP_COMPLETED'.
    CONSTANTS gc_event_edit TYPE fpm_event_id VALUE 'FPM_EDIT'.
    CONSTANTS gc_event_exit_to_main_step TYPE fpm_event_id VALUE 'FPM_EXIT_TO_MAIN_STEP'.
    CONSTANTS gc_event_expand_all TYPE fpm_event_id VALUE 'FPM_EXPAND_ALL'.
    CONSTANTS gc_event_final_action TYPE fpm_event_id VALUE 'FPM_FINAL_ACTION'.
    CONSTANTS gc_event_finish TYPE fpm_event_id VALUE 'FPM_FINISH'.
    CONSTANTS gc_event_form_embed_uibb TYPE fpm_event_id VALUE 'FPM_FORM_EMBED_UIBB'.
    CONSTANTS gc_event_goto_error_display TYPE fpm_event_id VALUE 'FPM_GOTO_ERROR_DISPLAY'.
    CONSTANTS gc_event_goto_start TYPE fpm_event_id VALUE 'FPM_GOTO_START'.
    CONSTANTS gc_event_handle_chip_inport TYPE fpm_event_id VALUE 'FPM_HANDLE_CHIP_INPORT'.
    CONSTANTS gc_event_invalidate_uibb TYPE fpm_event_id VALUE 'FPM_INVALIDATE_UIBB'.
    CONSTANTS gc_event_javascript_callback TYPE fpm_event_id VALUE 'FPM_JS_CALLBACK'.
    CONSTANTS gc_event_leave_initial_screen TYPE fpm_event_id VALUE 'FPM_LEAVE_INITIAL_SCREEN'.
    CONSTANTS gc_event_load_children TYPE fpm_event_id VALUE 'ON_LOAD_CHILDREN'.
    CONSTANTS gc_event_load_draft TYPE fpm_event_id VALUE 'FPM_LOAD_DRAFT'.
    CONSTANTS gc_event_local_edit TYPE fpm_event_id VALUE 'FPM_LOCAL_EDIT'.
    CONSTANTS gc_event_log TYPE fpm_event_id VALUE 'FPM_LOG'.
    CONSTANTS gc_event_maximize_uibb TYPE fpm_event_id VALUE 'FPM_MAXIMIZE_UIBB'.
    CONSTANTS gc_event_minimize_uibb TYPE fpm_event_id VALUE 'FPM_MINIMIZE_UIBB'.
    CONSTANTS gc_event_multiple_value TYPE fpm_event_id VALUE 'FPM_EXCECUTE_MULIPLE_VALUES'.
    CONSTANTS gc_event_navigate TYPE fpm_event_id VALUE 'FPM_NAVIGATE'.
    CONSTANTS gc_event_new TYPE fpm_event_id VALUE 'FPM_NEW'.
    CONSTANTS gc_event_next_object TYPE fpm_event_id VALUE 'FPM_NEXT_OBJECT'.
    CONSTANTS gc_event_next_step TYPE fpm_event_id VALUE 'FPM_NEXT_STEP'.
    CONSTANTS gc_event_open_dialog_box TYPE fpm_event_id VALUE 'FPM_OPEN_DIALOG'.
    CONSTANTS gc_event_open_side_panel TYPE fpm_event_id VALUE 'FPM_OPEN_SIDE_PANEL'.
    CONSTANTS gc_event_panel_selected TYPE fpm_event_id VALUE 'FPM_PANEL_SELECTED'.
    CONSTANTS gc_event_param_ats_sel_views TYPE fpm_event_param VALUE 'FPM_ATS_SELECTED_VIEWS'.
    CONSTANTS gc_event_param_button_type TYPE fpm_event_param VALUE 'FPM_BUTTON_TYPE'.
    CONSTANTS gc_event_param_chart_dd_field TYPE fpm_event_param VALUE 'FPM_CHART_DRILLDOWN_FIELD'.
    CONSTANTS gc_event_param_chart_selection TYPE fpm_event_param VALUE 'FPM_CHART_SELECTION'.
    CONSTANTS gc_event_param_chart_type TYPE fpm_event_param VALUE 'FPM_CHART_TYPE'.
    CONSTANTS gc_event_param_checked TYPE fpm_event_param VALUE 'FPM_CHECKED'.
    CONSTANTS gc_event_param_chip_port_event TYPE fpm_event_param VALUE 'FPM_CHIP_PORT_EVENT'.
    CONSTANTS gc_event_param_close_side_pnl TYPE fpm_event_param VALUE 'FPM_CLOSE_SIDE_PANEL'.
    CONSTANTS gc_event_param_collapsed TYPE fpm_event_param VALUE 'FPM_COLLAPSED'.
    CONSTANTS gc_event_param_comp_desc TYPE fpm_event_param VALUE 'FPM_COMPOSITE_DESCENDANTS'.
    CONSTANTS gc_event_param_confstep_id TYPE fpm_event_param VALUE 'GAF_CONFSTEP_ID'.
    CONSTANTS gc_event_param_conf_params TYPE fpm_event_param VALUE 'CONF_EVENT_PARAMS'.
    CONSTANTS gc_event_param_curr_cont_area TYPE fpm_event_param VALUE 'FPM_CURRENT_CONTENT_AREA'.
    CONSTANTS gc_event_param_data_record TYPE fpm_event_param VALUE 'DATA_RECORD'.
    CONSTANTS gc_event_param_designtime_mode TYPE fpm_event_param VALUE 'FPM_DESIGNTIME_MODE'.
    CONSTANTS gc_event_param_event_origin TYPE fpm_event_param VALUE 'FPM_EVENT_ORIGIN'.
    CONSTANTS gc_event_param_ext_nav_info TYPE fpm_event_param VALUE 'FPM_EXTERNAL_NAVIGATION_INFO'.
    CONSTANTS gc_event_param_fieldname TYPE fpm_event_param VALUE 'FIELDNAME'.
    CONSTANTS gc_event_param_fieldvalue TYPE fpm_event_param VALUE 'FIELDVALUE'.
    CONSTANTS gc_event_param_form_elem_id TYPE fpm_event_param VALUE 'FPM_FORM_ELEMENT_ID'.
    CONSTANTS gc_event_param_form_elem_type TYPE fpm_event_param VALUE 'FPM_FORM_ELEMENT_TYPE'.
    CONSTANTS gc_event_param_fpm_event_id TYPE fpm_event_param VALUE 'FPM_EVENT_ID'.
    CONSTANTS gc_event_param_il_selected_row TYPE fpm_event_param VALUE 'FPM_ITEM_LIST_SELECTED_ROW'.
    CONSTANTS gc_event_param_il_total_rows TYPE fpm_event_param VALUE 'FPM_ITEM_LIST_TOTAL_ROWS'.
    CONSTANTS gc_event_param_js_event_name TYPE fpm_event_param VALUE 'FPM_JS_EVENT'.
    CONSTANTS gc_event_param_keep_edit_mode TYPE fpm_event_param VALUE 'FPM_KEEP_EDIT_MODE'.
    CONSTANTS gc_event_param_list_of_inst TYPE fpm_event_param VALUE 'FPM_LIST_OF_UIBB_INSTANCES'.
    CONSTANTS gc_event_param_mainstep_id TYPE fpm_event_param VALUE 'GAF_MAINSTEP_ID'.
    CONSTANTS gc_event_param_maximize_stack TYPE fpm_event_param VALUE 'FPM_MAXIMIZE_STACK'.
    CONSTANTS gc_event_param_msg_user_data TYPE fpm_event_param VALUE 'MESSAGE_USER_DATA'.
    CONSTANTS gc_event_param_new_tab TYPE fpm_event_param VALUE 'FPM_NEW_TAB'.
    CONSTANTS gc_event_param_old_tab TYPE fpm_event_param VALUE 'FPM_OLD_TAB'.
    CONSTANTS gc_event_param_parent_uibb TYPE fpm_event_param VALUE 'PARENT_UIBB'.
    CONSTANTS gc_event_param_pers_reset TYPE fpm_event_param VALUE 'FPM_PERS_RESET'.
    CONSTANTS gc_event_param_phase_out TYPE fpm_event_param VALUE 'FPM_NAVIGATION_PHASE_OUT'.
    CONSTANTS gc_event_param_selected_uibb TYPE fpm_event_param VALUE 'FPM_SELECTED_UIBB'.
    CONSTANTS gc_event_param_sel_action_item TYPE fpm_event_param VALUE 'FPM_SELECTED_ACTION_ITEM'.
    CONSTANTS gc_event_param_source_cfg_id TYPE fpm_event_param VALUE 'SOURCE_CONFIG_ID'.
    CONSTANTS gc_event_param_source_cfg_type TYPE fpm_event_param VALUE 'SOURCE_CONFIG_TYPE'.
    CONSTANTS gc_event_param_source_cfg_var TYPE fpm_event_param VALUE 'SOURCE_CONFIG_VARIANT'.
    CONSTANTS gc_event_param_source_comp TYPE fpm_event_param VALUE 'SOURCE_COMPONENT'.
    CONSTANTS gc_event_param_source_inst_id TYPE fpm_event_param VALUE 'SOURCE_INSTANCE_ID'.
    CONSTANTS gc_event_param_source_uibb TYPE fpm_event_param VALUE 'SOURCE_UIBB'.
    CONSTANTS gc_event_param_std_elem_type TYPE fpm_event_param VALUE 'FPM_STANDARD_ELEMENT_TYPE'.
    CONSTANTS gc_event_param_substep_id TYPE fpm_event_param VALUE 'GAF_SUBSTEP_ID'.
    CONSTANTS gc_event_param_subvariant_id TYPE fpm_event_param VALUE 'GAF_SUBSTEP_VARIANT_ID'.
    CONSTANTS gc_event_param_subview_id TYPE fpm_event_param VALUE 'OIF_SUBVIEW_ID'.
    CONSTANTS gc_event_param_tb_element_type TYPE fpm_event_param VALUE 'FPM_TOOLBAR_ELEMENT_TYPE'.
    CONSTANTS gc_event_param_trgt_appl_alias TYPE fpm_event_param VALUE 'TARGET_APPLICATION_ALIAS'.
    CONSTANTS gc_event_param_trgt_appl_id TYPE fpm_event_param VALUE 'TARGET_APPLICATION_ID'.
    CONSTANTS gc_event_param_trgt_cont_area TYPE fpm_event_param VALUE 'TARGET_CONTENT_AREA'.
    CONSTANTS gc_event_param_variant_id TYPE fpm_event_param VALUE 'FPM_VARIANT_ID'.
    CONSTANTS gc_event_param_view_id TYPE fpm_event_param VALUE 'OIF_VIEW_ID'.
    CONSTANTS gc_event_param_wd_event_params TYPE fpm_event_param VALUE 'WDEVENT_PARAMS'.
    CONSTANTS gc_event_pers_cancel TYPE fpm_event_id VALUE 'FPM_PERS_CANCEL'.
    CONSTANTS gc_event_pers_open TYPE fpm_event_id VALUE 'FPM_PERS_OPEN'.
    CONSTANTS gc_event_pers_update TYPE fpm_event_id VALUE 'FPM_PERS_UPDATE'.
    CONSTANTS gc_event_previous_object TYPE fpm_event_id VALUE 'FPM_PREVIOUS_OBJECT'.
    CONSTANTS gc_event_previous_step TYPE fpm_event_id VALUE 'FPM_PREVIOUS_STEP'.
    CONSTANTS gc_event_print TYPE fpm_event_id VALUE 'FPM_PRINT'.
    CONSTANTS gc_event_print_preview TYPE fpm_event_id VALUE 'FPM_PRINT_PREVIEW'.
    CONSTANTS gc_event_qv_dataset_link_click TYPE fpm_event_id VALUE 'FPM_QV_DATASET_LINK_CLICK'.
    CONSTANTS gc_event_qv_thing_link_click TYPE fpm_event_id VALUE 'FPM_QV_THING_LINK_CLICK'.
    CONSTANTS gc_event_read_only TYPE fpm_event_id VALUE 'FPM_READ_ONLY'.
    CONSTANTS gc_event_redo TYPE fpm_event_id VALUE 'FPM_REDO'.
    CONSTANTS gc_event_refresh TYPE fpm_event_id VALUE 'FPM_REFRESH'.
    CONSTANTS gc_event_resize_splitter TYPE fpm_event_id VALUE 'FPM_RESIZE_SPLITTER'.
    CONSTANTS gc_event_resume TYPE fpm_event_id VALUE 'FPM_RESUME'.
    CONSTANTS gc_event_save TYPE fpm_event_id VALUE 'FPM_SAVE'.
    CONSTANTS gc_event_save_and_back_to_main TYPE fpm_event_id VALUE 'FPM_SAVE_AND_BACK_TO_MAIN'.
    CONSTANTS gc_event_save_as TYPE fpm_event_id VALUE 'FPM_SAVE_AS'.
    CONSTANTS gc_event_save_draft TYPE fpm_event_id VALUE 'FPM_SAVE_DRAFT'.
    CONSTANTS gc_event_select_variant TYPE fpm_event_id VALUE 'FPM_SELECT_VARIANT'.
    CONSTANTS gc_event_send TYPE fpm_event_id VALUE 'FPM_SEND'.
    CONSTANTS gc_event_set_item_list_params TYPE fpm_event_id VALUE 'FPM_SET_ITEM_LIST_PARAMS'.
    CONSTANTS gc_event_start TYPE fpm_event_id VALUE 'FPM_START'.
    CONSTANTS gc_event_start_over TYPE fpm_event_id VALUE 'FPM_GOTO_START'.
    CONSTANTS gc_event_switch_mode TYPE fpm_event_id VALUE 'FPM_SWITCH_MODE'.
    CONSTANTS gc_event_tab_change TYPE fpm_event_id VALUE 'FPM_TAB_CHANGE'.
    CONSTANTS gc_event_toggle_page_master TYPE fpm_event_id VALUE 'FPM_TOGGLE_PAGE_MASTER'.
    CONSTANTS gc_event_tray_toggle TYPE fpm_event_id VALUE 'FPM_TRAY_TOGGLE'.
    CONSTANTS gc_event_uibb_selected TYPE fpm_event_id VALUE 'FPM_UIBB_SELECTED'.
    CONSTANTS gc_event_undo TYPE fpm_event_id VALUE 'FPM_UNDO'.
    CONSTANTS gc_event_vbi_context_menu_req TYPE fpm_event_id VALUE 'FPM_VBI_CONTEXT_MENU_REQUEST'.
    CONSTANTS gc_event_vbi_detail_request TYPE fpm_event_id VALUE 'FPM_VBI_DETAIL_REQUEST'.
    CONSTANTS gc_event_vbi_drop TYPE fpm_event_id VALUE 'FPM_VBI_DROP'.
    CONSTANTS gc_event_view_switch TYPE fpm_event_id VALUE 'FPM_VIEW_SWITCH'.

    DATA mo_event_data TYPE REF TO if_fpm_parameter.
    DATA ms_source_uibb TYPE ty_s_uibb_key.
    DATA mv_event_adapts_context TYPE boole_d.
    DATA mv_event_id TYPE fpm_event_id.
    DATA mv_event_is_transactional TYPE boole_d.
    DATA mv_event_is_validating TYPE boole_d.
    DATA mv_is_implicit_edit TYPE boole_d.

    METHODS constructor
      IMPORTING
        iv_event_id         TYPE fpm_event_id
        iv_is_validating    TYPE boole_d OPTIONAL
        iv_is_transactional TYPE boole_d OPTIONAL
        iv_adapts_context   TYPE boole_d OPTIONAL
        io_event_data       TYPE REF TO if_fpm_parameter OPTIONAL
        is_source_uibb      TYPE fpm_s_uibb_instance_key OPTIONAL.

* SAP's default for IV_ACTION_TYPE is IF_FPM_CONSTANTS=>GC_ACTION_TYPE-STANDARD;
* IF_FPM_CONSTANTS is not part of this library, '0' is the documented value of
* "Standard" for data element FPM_ACTION_TYPE.
    CLASS-METHODS create_by_id
      IMPORTING
        iv_event_id     TYPE fpm_event_id
        io_event_data   TYPE REF TO if_fpm_parameter OPTIONAL
        iv_action_type  TYPE fpm_action_type DEFAULT '0'
      RETURNING
        VALUE(ro_event) TYPE REF TO cl_fpm_event.
ENDCLASS.

CLASS cl_fpm_event IMPLEMENTATION.

  METHOD constructor.
    mv_event_id = iv_event_id.
    mv_event_is_validating = iv_is_validating.
    mv_event_is_transactional = iv_is_transactional.
    mv_event_adapts_context = iv_adapts_context.

    IF io_event_data IS BOUND.
      mo_event_data = io_event_data.
    ELSE.
      CREATE OBJECT mo_event_data TYPE cl_fpm_parameter.
    ENDIF.

    ms_source_uibb-component = is_source_uibb-component.
    ms_source_uibb-config_id = is_source_uibb-config_id.
    ms_source_uibb-config_type = is_source_uibb-config_type.
    ms_source_uibb-config_var = is_source_uibb-config_var.
    ms_source_uibb-instance_id = is_source_uibb-instance_id.
  ENDMETHOD.

  METHOD create_by_id.
    CREATE OBJECT ro_event
      EXPORTING
        iv_event_id   = iv_event_id
        io_event_data = io_event_data.
  ENDMETHOD.

ENDCLASS.
