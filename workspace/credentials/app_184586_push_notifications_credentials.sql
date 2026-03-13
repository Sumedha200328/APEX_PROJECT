prompt --workspace/credentials/app_184586_push_notifications_credentials
begin
--   Manifest
--     CREDENTIAL: App 184586 Push Notifications Credentials
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>7510587919566090795
,p_default_application_id=>184586
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SUMEDHAROYSETT'
);
wwv_imp_workspace.create_credential(
 p_id=>wwv_flow_imp.id(78338618831703358707)
,p_name=>'App 184586 Push Notifications Credentials'
,p_static_id=>'App_184586_Push_Notifications_Credentials'
,p_authentication_type=>'KEY_PAIR'
,p_prompt_on_install=>false
);
wwv_flow_imp.component_end;
end;
/
