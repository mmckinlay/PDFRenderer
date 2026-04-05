/**
 * This class is used to retrieve PDF_Configuration__mdt objects.
 * In Unit tests, DML is not supported on these objects, so we can override this class to mock inserts
 */
public virtual class PDFConfigurationDAO {
/*
    public virtual List<PDF_Configuration__mdt> getConfigurationByActionName(String actionName) {
        List<PDF_Configuration__mdt> result = [select Action_Name__c, Active__c, Append_Date_To_Filename__c, Content_Template_Name__c,
                                               Content_Title__c, Email_BCC__c, Email_Body_Type__c, Email_CC__c,
                                               Email_Template_Name__c, Email_To__c, Filename__c, Link_File_To_Who_Object__c, Link_File_To_What_Object__c,
                                               Org_Wide_Email_Address_Display_Name__c, Send_Email__c, Use_Org_Wide_Email_Address__c,
                                               WhatId__c, WhoId__c
                                               from PDF_Configuration__mdt where Action_Name__c = :actionName];
        return result;
    }
*/
    public virtual List<PDF_Configuration__mdt> getConfigurationByActionName(String actionName) {
        String objectName = 'PDF_Configuration__mdt';
        String whereClause = 'Action_Name__c = :actionName';
        Map<String, Object> bindMap = new Map<String,Object>();
        bindMap.put('actionName', actionName);
        String queryString = QueryUtil.getQueryStringAllFields(objectName, whereClause);
        List<PDF_Configuration__mdt> result = QueryUtil.getQueryWithBinds(queryString, bindMap);
        return result;
    }
}