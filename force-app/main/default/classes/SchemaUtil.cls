public with sharing class SchemaUtil {

    public static String getObjectNameById(Id recordId) {
        if (recordId != null) {
            return recordId.getSObjectType().getDescribe().getName();         
        } else {
            return null;
        }
    }

    public static Set<String> getAllFieldNames(String objectName) {
        Schema.SObjectType sObjectType = Schema.getGlobalDescribe().get(objectName);
        Map<String, Schema.SObjectField> fieldsMap = sObjectType.getDescribe().fields.getMap();
        return fieldsMap.keySet();
    }
}