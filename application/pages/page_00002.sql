prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>7510587919566090795
,p_default_application_id=>184586
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SUMEDHAROYSETT'
);
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'CHAT'
,p_alias=>'CHAT'
,p_step_title=>'CHAT'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'window.SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;',
'',
'// Attach to global scope so it''s accessible everywhere',
'window.recognition = new window.SpeechRecognition();',
'window.recognition.interimResults = false;',
'window.recognition.lang = ''en-US'';',
'',
'',
'',
'window.recognition.onresult = function(event) {',
'    const transcript = event.results[0][0].transcript;',
'    console.log("Heard:", transcript);',
'',
'    // Find the text area using its class',
'    const textAreaElement = document.querySelector(''.messgaes'');',
'',
'    // Check if the element exists',
'    if (textAreaElement) {',
'        // Set the value of the text area to the spoken transcript',
'        textAreaElement.value = transcript;',
'    } else {',
'        console.error("Text area with class ''messgaes'' not found.");',
'    }',
'};',
'',
'window.recognition.onerror = function(event) {',
'    console.error("Speech recognition error:", event.error);',
'};',
'',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* BEGIN comments/chat region styles */',
'.t-Chat .t-Chat--own .t-Comments-icon {',
'  margin-right: 0;',
'  margin-left: 12px;',
'}',
'',
'.t-Chat .t-Chat--own {',
'  flex-direction: row-reverse;',
'}',
'',
'.t-Chat .t-Chat--own .t-Comments-body {',
'  align-items: flex-end;',
'}',
'',
'.t-Chat .t-Chat--own .t-Comments-comment:after {',
'  border-left-color: var(--ut-comment-chat-background-color);',
'  border-right-color: rgba(0,0,0,0);',
'  right: none;',
'  left: 100%;',
'}',
'',
'.t-Chat .t-Comments {',
'   height: 470px;',
'   overflow: scroll;',
'}',
'',
'#functional_chat{',
'    width: 50%;',
'    height: auto;',
'    background-color: antiquewhite;',
'    margin-left: 25%;',
'}',
'#chat-messages {',
'  overflow-x: hidden !important;',
'  white-space: normal !important;',
'}',
'',
'#chat-messages .t-Comments {',
'  overflow-x: hidden !important;',
'  white-space: normal !important;',
'}',
'.t-Form-itemWrapper{',
'        width: 300px;',
'}',
'/* Remove internal padding to align scrollbar */',
'#chat-messages .t-Comments {',
'  padding-right: 0 !important;',
'  margin-right: 0 !important;',
'  overflow-y: auto !important;',
'  overflow-x: hidden !important;',
'  box-sizing: border-box;',
'}',
'',
unistr('/* Optional: Make sure content inside doesn\2019t force scrolling horizontally */'),
'#chat-messages .t-Comments * {',
'  max-width: 100% !important;',
'  box-sizing: border-box;',
'}',
'.a-FileDrop--iconDropzone ',
'{',
'    left: 130px;',
'    top: -26px;',
'    width: 55px;',
'    align-items: center;',
'    padding: 0%;',
'    background-color: bisque;',
'}',
'',
''))
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(65955257903800838017)
,p_plug_name=>'Chat Region'
,p_region_name=>'functional_chat'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_new_grid_row=>false
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(65955258011446838018)
,p_plug_name=>'Buttons'
,p_parent_plug_id=>wwv_flow_imp.id(65955257903800838017)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--hiddenOverflow:margin-top-lg:margin-bottom-sm'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(66683776899381861190)
,p_name=>'Chat messages'
,p_region_name=>'chat-messages'
,p_parent_plug_id=>wwv_flow_imp.id(65955257903800838017)
,p_template=>4501440665235496320
,p_display_sequence=>10
,p_region_css_classes=>'t-Chat'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Comments--chat'
,p_new_grid_row=>false
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    CU.USER_NAME,',
'    -- Combine image and text into a single COMMENT_TEXT column with HTML',
'    CASE',
'        WHEN C.IMAGE_MESSAGE IS NOT NULL AND C.MESSAGE_TEXT IS NOT NULL THEN',
'            -- Both image and text exist: Image first, then text with a line break',
'            ''<img src="'' || ''f?p='' || :APP_ID || '':'' || :APP_PAGE_ID || '':'' || :APP_SESSION || '':DOWNLOAD:NO::P2_MESSAGE_ID:'' || C.MESSAGE_ID || ''" style="max-width: 250px; display: block; margin-bottom: 5px;max-height:100px;" />'' ||',
'            ''<span style="display: block;">'' || APEX_ESCAPE.HTML(C.MESSAGE_TEXT) || ''</span>''',
'        WHEN C.IMAGE_MESSAGE IS NOT NULL THEN',
'            -- Only image exists',
'            ''<img src="'' || ''f?p='' || :APP_ID || '':'' || :APP_PAGE_ID || '':'' || :APP_SESSION || '':DOWNLOAD:NO::P2_MESSAGE_ID:'' || C.MESSAGE_ID || ''" style="max-width: 250px;" />''',
'        WHEN C.MESSAGE_TEXT IS NOT NULL THEN',
'            -- Only text exists',
'            APEX_ESCAPE.HTML(C.MESSAGE_TEXT) -- Ensure text is escaped to prevent XSS',
'        ELSE',
'            NULL -- If neither image nor text, return NULL for COMMENT_TEXT',
'    END AS COMMENT_TEXT,',
'    TO_CHAR(C.CREATED_DATE, ''DD Mon YYYY HH:MI AM'') AS COMMENT_DATE,',
'    APEX_STRING.GET_INITIALS(CU.USER_NAME) AS USER_ICON,',
'    CASE',
'        WHEN UPPER(CU.EMAIL) = UPPER(v(''APP_USER'')) THEN ''t-Chat--own''',
'        ELSE NULL',
'    END AS COMMENT_MODIFIERS,',
'    NULL AS ACTIONS,',
'    NULL AS ATTRIBUTE_1,',
'    NULL AS ATTRIBUTE_2,',
'    NULL AS ATTRIBUTE_3,',
'    NULL AS ATTRIBUTE_4',
'FROM TB_CHAT_MESSAGES C',
'JOIN CHATTING_USERS CU ON CU.ID = C.USER_ID',
'ORDER BY C.CREATED_DATE ASC;',
'',
'',
''))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P2_MESSAGE_ID'
,p_lazy_loading=>false
,p_query_row_template=>2613168815517880001
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No Chat found'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_prn_format=>'PDF'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(66683779322449861398)
,p_query_column_id=>1
,p_column_alias=>'USER_NAME'
,p_column_display_sequence=>3
,p_column_heading=>'User Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(65955259983505838037)
,p_query_column_id=>2
,p_column_alias=>'COMMENT_TEXT'
,p_column_display_sequence=>26
,p_column_heading=>'Comment Text'
,p_heading_alignment=>'LEFT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(65955260007188838038)
,p_query_column_id=>3
,p_column_alias=>'COMMENT_DATE'
,p_column_display_sequence=>46
,p_column_heading=>'Comment Date'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(65955257258748838010)
,p_query_column_id=>4
,p_column_alias=>'USER_ICON'
,p_column_display_sequence=>16
,p_column_heading=>'User Icon'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(65955257883828838016)
,p_query_column_id=>5
,p_column_alias=>'COMMENT_MODIFIERS'
,p_column_display_sequence=>56
,p_column_heading=>'Comment Modifiers'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75900764065181439735)
,p_query_column_id=>6
,p_column_alias=>'ACTIONS'
,p_column_display_sequence=>66
,p_column_heading=>'Actions'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75900764176873439736)
,p_query_column_id=>7
,p_column_alias=>'ATTRIBUTE_1'
,p_column_display_sequence=>76
,p_column_heading=>'Attribute 1'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75900764295552439737)
,p_query_column_id=>8
,p_column_alias=>'ATTRIBUTE_2'
,p_column_display_sequence=>86
,p_column_heading=>'Attribute 2'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75900764343062439738)
,p_query_column_id=>9
,p_column_alias=>'ATTRIBUTE_3'
,p_column_display_sequence=>96
,p_column_heading=>'Attribute 3'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75900764419301439739)
,p_query_column_id=>10
,p_column_alias=>'ATTRIBUTE_4'
,p_column_display_sequence=>106
,p_column_heading=>'Attribute 4'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(66683776197660861188)
,p_plug_name=>'Breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(66676698148539713076)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
,p_required_patch=>wwv_flow_imp.id(66676697567736713075)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(75900764665025439741)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(65955258011446838018)
,p_button_name=>'MIC'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--padTop:t-Button--gapBottom'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Mic'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-microphone'
,p_grid_new_row=>'N'
,p_grid_column=>9
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(65955258241660838020)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(65955258011446838018)
,p_button_name=>'SEND'
,p_button_static_id=>'post-message-btn'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--padLeft:t-Button--gapRight:t-Button--padTop'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Send'
,p_icon_css_classes=>'fa-chevron-circle-right'
,p_grid_new_row=>'N'
,p_grid_column=>10
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(65955258377143838021)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(66683776899381861190)
,p_button_name=>'RESET'
,p_button_static_id=>'reset_chat'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(65955258170786838019)
,p_name=>'P2_MESSAGE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(65955258011446838018)
,p_prompt=>'Message'
,p_placeholder=>'Enter your Message...'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_css_classes=>'messgaes'
,p_begin_on_new_line=>'N'
,p_grid_column=>1
,p_grid_label_column_span=>1
,p_field_template=>2040785906935475274
,p_item_css_classes=>'col col-10 col-xxs-10 col-xs-10 col-sm-10 col-md-10 col-lg-10 col-xl-10 col-xxl-11 col-start'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(75900761493729439709)
,p_name=>'P2_UPLOAD_FILE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(65955258011446838018)
,p_display_as=>'NATIVE_IMAGE_UPLOAD'
,p_cSize=>30
,p_tag_css_classes=>'upload_image'
,p_begin_on_new_line=>'N'
,p_grid_column=>5
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_multiple_files', 'Y',
  'display_as', 'DROPZONE_ICON',
  'max_height', '100',
  'max_width', '100',
  'preview_size', 'AUTO',
  'purge_files_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(75900763076201439725)
,p_name=>'P2_MESSAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(65955257903800838017)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(75900764764269439742)
,p_name=>'P2_MIC_STATUS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(65955257903800838017)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(65955259532664838033)
,p_computation_sequence=>10
,p_computation_item=>'P2_MESSAGE'
,p_computation_point=>'BEFORE_HEADER'
,p_computation_type=>'STATIC_ASSIGNMENT'
,p_computation_error_message=>'Clear the message if page is refreshed.'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(65955258458243838022)
,p_name=>'Move refresh button'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(65955258593463838023)
,p_event_id=>wwv_flow_imp.id(65955258458243838022)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'$( "#reset_chat" ).appendTo( $( "#functional_chat .t-Region-headerItems.t-Region-headerItems--buttons" ) );'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(65955259146503838029)
,p_name=>'after Chat refresh - scroll to bottom'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(66683776899381861190)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(65955259297448838030)
,p_event_id=>wwv_flow_imp.id(65955259146503838029)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// $("#chat-messages .t-Comments").scrollTop($("#chat-messages .t-Comments")[0].scrollHeight);',
'',
'',
'var chatRegion = $("#chat-messages .t-Comments")[0];',
'if (chatRegion) {',
'  $("#chat-messages .t-Comments").scrollTop(chatRegion.scrollHeight);',
'}',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(65955259300733838031)
,p_name=>'Post Message on Enter Key Down'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_MESSAGE'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'event.key == ''Enter'' && !apex.item("P2_MESSAGE").isEmpty()'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'keydown'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(65955259409307838032)
,p_event_id=>wwv_flow_imp.id(65955259300733838031)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Trigger button click',
'$("#post-message-btn").click();'))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(65955259647930838034)
,p_name=>'When Reset button pressed - delete test messages'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(65955258377143838021)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(65955259782439838035)
,p_event_id=>wwv_flow_imp.id(65955259647930838034)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>'delete from TB_CHAT_MESSAGES where CREATED_DATE > to_date(''21072025'',''ddmmyyyy'');'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(65955259816352838036)
,p_event_id=>wwv_flow_imp.id(65955259647930838034)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.message.showPageSuccess("Messages were reset.");',
'apex.region("chat-messages").refresh();',
'apex.item("P2_MESSAGE").setValue("");',
'apex.item("P2_MESSAGE").enable();',
'apex.item("P2_MESSAGE").setFocus();'))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(75900764859874439743)
,p_name=>'Start/Stop Speech Recognition'
,p_event_sequence=>60
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(75900764665025439741)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(75900764926229439744)
,p_event_id=>wwv_flow_imp.id(75900764859874439743)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if (apex.item(''P2_MIC_STATUS'').getValue() === ''ON'') {',
'    window.recognition.stop();',
'    console.log(''Voice recognition stopped.'');',
'    apex.item(''P2_MIC_STATUS'').setValue(''OF'');',
'} else {',
'    window.recognition.start();',
'    console.log(''Voice recognition started...'');',
'    apex.item(''P2_MIC_STATUS'').setValue(''ON'');',
'}'))
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(75900761684905439711)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into table'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    lv_id         NUMBER;',
'    lv_is_owner   VARCHAR2(10) := ''No'';',
'    v_photo       BLOB;',
'    v_filename    VARCHAR2(1000);',
'    v_mimetype    VARCHAR2(1000);',
'BEGIN',
'    BEGIN',
'        SELECT id',
'        INTO lv_id',
'        FROM CHATTING_USERS',
'        WHERE UPPER(email) = UPPER(V(''APP_USER''));',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RETURN;',
'    END;',
'',
'    IF UPPER(V(''APP_USER'')) = ''AMITROY@GMAIL.COM'' THEN',
'        lv_is_owner := ''Yes'';',
'    END IF;',
'',
'    IF :P2_UPLOAD_FILE IS NOT NULL THEN',
'        SELECT BLOB_CONTENT, NAME, MIME_TYPE',
'        INTO v_photo, v_filename, v_mimetype',
'        FROM APEX_APPLICATION_TEMP_FILES',
'        WHERE NAME = :P2_UPLOAD_FILE;',
'        INSERT INTO TB_CHAT_MESSAGES (',
'            USER_ID,',
'            IS_OWNER,',
'            MESSAGE_TEXT,',
'            IMAGE_MESSAGE,',
'            FILE_NAME,',
'            MIMETYPE',
'        ) VALUES (',
'            lv_id,',
'            lv_is_owner,',
'            :P2_MESSAGE,',
'            v_photo,',
'            v_filename,',
'            v_mimetype',
'        );',
'    ELSE',
'        INSERT INTO TB_CHAT_MESSAGES (',
'            USER_ID,',
'            IS_OWNER,',
'            MESSAGE_TEXT',
'        ) VALUES (',
'            lv_id,',
'            lv_is_owner,',
'            :P2_MESSAGE',
'        );',
'    END IF;',
'        SELECT MESSAGE_ID ',
'        INTO :P2_MESSAGE_ID',
'         FROM TB_CHAT_MESSAGES   WHERE ROWNUM=1 ORDER BY MESSAGE_ID DESC;',
'         apex_pwa.send_push_notification (',
'        p_application_id => 100,',
'        p_user_name      => ''SMITH'',',
'        p_title          => ''Notification Title'',',
'        p_body           => ''Notification Body'' );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(65955258241660838020)
,p_internal_uid=>75900761684905439711
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(75900762965484439724)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'DOWNLOAD_IMAGE '
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_blob BLOB;',
'    l_mime VARCHAR2(255);',
'BEGIN',
'    SELECT image_message, mimetype',
'    INTO l_blob, l_mime',
'    FROM tb_chat_messages',
'    WHERE message_id = :P2_MESSAGE_ID;',
'',
'    sys.htp.init;',
'    sys.owa_util.mime_header(l_mime, FALSE);',
'    sys.htp.p(''Content-Length: '' || dbms_lob.getlength(l_blob));',
'    sys.owa_util.http_header_close;',
'    sys.wpg_docload.download_file(l_blob);',
'    apex_application.g_unrecoverable_error := true;',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        NULL;',
':P2_NEW:=''dOWNLOAD'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'DOWNLOAD'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>75900762965484439724
);
wwv_flow_imp.component_end;
end;
/
