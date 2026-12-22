INTERFACE if_fpm_ovp PUBLIC.
* Overview page (OVP) API. Types and method signatures per
* sapdatasheet.org/abap/clas/if_fpm_ovp.html. Only the subset listed here is
* provided; the remaining 47 methods and their types are not yet available

  TYPES ty_s_uibb_key TYPE cl_fpm_event=>ty_s_uibb_key.

  TYPES:
    BEGIN OF ty_s_uibb,
      fpm_primary_attribute  TYPE fpm_element_id,
      component              TYPE fpm_component_name,
      interface_view         TYPE fpm_view_name,
      config_id              TYPE wdy_config_id,
      config_type            TYPE wdy_config_type,
      config_var             TYPE wdy_config_var,
      instance_id            TYPE fpm_instance_id,
      location               TYPE fpm_location,
      row                    TYPE fpm_row,
      index                  TYPE fpm_index,
      default_in_stack       TYPE fpm_default_uibb_in_stack,
      needs_stretching       TYPE fpm_needs_stretching,
      hidden                 TYPE fpm_hidden,
      type                   TYPE fpm_uibb_render_type,
      collapsed              TYPE fpm_collapsed,
      title                  TYPE fpm_uibb_title,
      image                  TYPE fpm_image,
      padding                TYPE fpm_padding,
      instance_style         TYPE fpm_instance_style,
      explanation_text       TYPE fpm_explanation,
      explanation_document   TYPE fpm_explanation_document,
      default_edit_page      TYPE fpm_default_edit_page,
      default_details_page   TYPE fpm_default_details_page,
      capture_actions        TYPE fpm_capture_exposable_actions,
      toolbar_instance_style TYPE fpm_instance_style,
    END OF ty_s_uibb.
  TYPES ty_t_uibb TYPE STANDARD TABLE OF ty_s_uibb WITH DEFAULT KEY.

  TYPES:
    BEGIN OF ty_s_content_area,
      id                            TYPE fpm_content_area_id,
      type                          TYPE fpm_content_area_type,
      title                         TYPE fpm_content_area_title,
      title_hidden                  TYPE fpm_content_area_title_hidden,
      title_instance_style          TYPE fpm_title_instance_style,
      default                       TYPE fpm_default_content_area,
      explanation_text              TYPE fpm_explanation,
      explanation_document          TYPE fpm_explanation_document,
      instance_style                TYPE fpm_instance_style,
      dlg_name                      TYPE fpm_dialog_window_name,
      dlg_button_set                TYPE fpm_dialog_button_set,
      dlg_text_for_ok_button        TYPE fpm_dialog_ok_text,
      dlg_text_for_yes_button       TYPE fpm_dialog_yes_text,
      dlg_text_for_no_button        TYPE fpm_dialog_no_text,
      dlg_text_for_cancel_button    TYPE fpm_dialog_cancel_text,
      dlg_text_for_close_button     TYPE fpm_dialog_close_text,
      dlg_tooltip_for_ok_button     TYPE fpm_dialog_ok_tooltip,
      dlg_tooltip_for_yes_button    TYPE fpm_dialog_yes_tooltip,
      dlg_tooltip_for_no_button     TYPE fpm_dialog_no_tooltip,
      dlg_tooltip_for_cancel_button TYPE fpm_dialog_cancel_tooltip,
      dlg_tooltip_for_close_button  TYPE fpm_dialog_close_tooltip,
      dlg_width                     TYPE fpm_dialog_box_width,
      dlg_height                    TYPE fpm_dialog_box_height,
      action_type_pers_dialog       TYPE fpm_action_type_call_pers,
      action_type_drag_drop_ab      TYPE fpm_action_type_drag_and_drop,
      action_type_close             TYPE fpm_action_type_close,
      personalization_enabled       TYPE fpm_personalization_enabled,
      uibb_selector_enabled         TYPE fpm_uibb_selector_enabled,
      toolbar_instance_style        TYPE fpm_instance_style,
    END OF ty_s_content_area.
  TYPES ty_t_content_area TYPE STANDARD TABLE OF ty_s_content_area WITH DEFAULT KEY.

  TYPES:
    BEGIN OF ty_s_toolbar_button,
      element_id          TYPE fpm_element_id,
      index               TYPE fpm_index,
      text                TYPE fpm_text,
      image               TYPE fpm_image,
      tooltip             TYPE fpm_tooltip,
      hotkey              TYPE fpm_hotkey,
      design              TYPE fpm_toolbar_button_design,
      explanation_text    TYPE fpm_explanation,
      enabled             TYPE fpm_enabled,
      visibility          TYPE fpm_visibility,
      alignment           TYPE fpm_toolbar_element_alignment,
      has_separator       TYPE fpm_add_separator,
      instance_style      TYPE fpm_instance_style,
      action_id           TYPE fpm_action_id,
      event_id            TYPE fpm_event_id,
      event_parameters    TYPE fpm_t_parameter,
      action_type         TYPE fpm_action_type,
      target_content_area TYPE fpm_target_content_area,
      component           TYPE fpm_component_name,
      interface_view      TYPE fpm_view_name,
      config_id           TYPE wdy_config_id,
      config_type         TYPE wdy_config_type,
      config_var          TYPE wdy_config_var,
      instance_id         TYPE fpm_instance_id,
    END OF ty_s_toolbar_button.
  TYPES ty_t_toolbar_button TYPE STANDARD TABLE OF ty_s_toolbar_button WITH DEFAULT KEY.

  TYPES:
    BEGIN OF ty_s_toolbar_element,
      element_id TYPE fpm_element_id,
      type       TYPE fpm_tb_element_type,
      index      TYPE fpm_index,
      alignment  TYPE fpm_toolbar_element_alignment,
    END OF ty_s_toolbar_element.
  TYPES ty_t_toolbar_element TYPE STANDARD TABLE OF ty_s_toolbar_element WITH DEFAULT KEY.

  TYPES:
    BEGIN OF ty_s_application_parameters,
      title                   TYPE fpm_idr_title,
      title_instance_style    TYPE fpm_title_instance_style,
      personalization_enabled TYPE fpm_personalization_enabled,
      help_enabled            TYPE fpm_help_enabled,
      print_enabled           TYPE fpm_print_enabled,
      page_selector_enabled   TYPE fpm_page_selector_enabled,
      instance_style          TYPE fpm_instance_style,
    END OF ty_s_application_parameters.

  METHODS change_application_parameters
    IMPORTING
      is_application_parameters TYPE ty_s_application_parameters.

  METHODS change_content_area
    IMPORTING
      is_content_area TYPE ty_s_content_area
    RAISING
      cx_fpm_floorplan.

  METHODS change_toolbar_button
    IMPORTING
      is_toolbar_button           TYPE ty_s_toolbar_button
      iv_content_area             TYPE fpm_content_area_id OPTIONAL
      iv_uibb_primary_attribute   TYPE fpm_element_id OPTIONAL
      is_page_master_uibb_key     TYPE ty_s_uibb_key OPTIONAL
      iv_override_existing_action TYPE abap_bool DEFAULT abap_false
    RAISING
      cx_fpm_floorplan.

  METHODS change_uibb
    IMPORTING
      is_uibb                  TYPE ty_s_uibb
      iv_section               TYPE fpm_section_id OPTIONAL
      iv_add_uibb_to_new_stack TYPE abap_bool DEFAULT abap_false
    RAISING
      cx_fpm_floorplan.

  METHODS get_application_parameters
    RETURNING
      VALUE(rs_application_parameters) TYPE ty_s_application_parameters.

  METHODS get_content_areas
    EXPORTING
      et_content_area TYPE ty_t_content_area.

  METHODS get_current_content_area
    RETURNING
      VALUE(rs_current_content_area) TYPE ty_s_content_area.

  METHODS get_event
    RETURNING
      VALUE(ro_event) TYPE REF TO cl_fpm_event.

  METHODS get_toolbar_button
    IMPORTING
      iv_toolbar_element_id     TYPE fpm_element_id
      iv_content_area           TYPE fpm_content_area_id OPTIONAL
      iv_uibb_primary_attribute TYPE fpm_element_id OPTIONAL
      is_page_master_uibb_key   TYPE ty_s_uibb_key OPTIONAL
    EXPORTING
      es_toolbar_button         TYPE ty_s_toolbar_button
    RAISING
      cx_fpm_floorplan.

  METHODS get_toolbar_elements
    IMPORTING
      iv_content_area           TYPE fpm_content_area_id OPTIONAL
      iv_uibb_primary_attribute TYPE fpm_element_id OPTIONAL
      is_page_master_uibb_key   TYPE ty_s_uibb_key OPTIONAL
      iv_event_id               TYPE fpm_event_id OPTIONAL
    EXPORTING
      et_toolbar_element        TYPE ty_t_toolbar_element
    RAISING
      cx_fpm_floorplan.

  METHODS get_uibbs
    IMPORTING
      iv_content_area       TYPE fpm_content_area_id OPTIONAL
      iv_section            TYPE fpm_section_id OPTIONAL
    EXPORTING
      et_uibb               TYPE ty_t_uibb
      es_maximized_uibb_key TYPE ty_s_uibb_key
    RAISING
      cx_fpm_floorplan.

  METHODS remove_uibb
    IMPORTING
      iv_primary_attribute TYPE fpm_element_id
    RAISING
      cx_fpm_floorplan.

ENDINTERFACE.
