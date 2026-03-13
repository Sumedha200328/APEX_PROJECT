prompt --application/shared_components/security/authentications/chat_user_authentication
begin
--   Manifest
--     AUTHENTICATION: Chat user Authentication
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>7510587919566090795
,p_default_application_id=>184586
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SUMEDHAROYSETT'
);
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(66725745814289762028)
,p_name=>'Chat user Authentication'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attribute_03=>'user_aut'
,p_attribute_05=>'N'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'FUNCTION user_aut( p_username IN varchar2, p_password IN varchar2',
')',
'RETURN BOOLEAN',
'AS',
'lc_pwd_exit VARCHAR2(1);',
'BEGIN',
'SELECT ''y'' INTO  lc_pwd_exit',
'from CHATTING_USERS',
'where upper(EMAIL)=upper(p_username) AND PASSWORD = p_password ;',
'RETURN TRUE;',
'EXCEPTION',
'WHEN NO_DATA_FOUND',
'THEN RETURN FALSE;',
'END;'))
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>15641041937025
);
wwv_flow_imp.component_end;
end;
/
