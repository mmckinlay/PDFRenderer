public with sharing class QueryUtil {
     
    public static String getValueFromField(Id recordId, String fieldName) {
        String result = null;
        // Get the name of the Object
        String objectName = recordId.getSObjectType().getDescribe().getName();
        // Create query string for dynamic SOQL
        String sSelect = 'select Id, ';
		String sName = fieldName;
		String sFrom = ' from ';
		String sWhere = ' where Id = :recordId limit 1';
		String sQuery = sSelect + sName + sFrom + + objectName + sWhere;
		List<SObject> resultSet = Database.query(sQuery);
        
        // fieldName could be an object field (e.g. 'Email__c') or a parent object field e.g. 'Contact.Email'
        String[] splitFieldName = splitString(fieldName, '\\.');
        if (splitFieldName.size() == 1) {
			result = (String)resultSet[0].get(splitFieldName[0]);            
        } else if (splitFieldName.size() == 2) {
            result = (String)resultSet[0].getSObject(splitFieldName[0]).get(splitFieldName[1]);
        }
        return result;
    }
    
    // Input contains a comma separated list of field names that are requested email addresses
    public static List<String> getValuesFromFieldList(Id recordId, String fieldNames) {
        if (fieldNames == null || ''.equals(fieldNames)) {
            return null;
        }
        List<String> result = new List<String>();
        // Get the name of the Object
        String objectName = recordId.getSObjectType().getDescribe().getName();
        // Create query string for dynamic SOQL
        String sSelect = 'select Id, ';
		String sName = fieldNames;
		String sFrom = ' from ';
		String sWhere = ' where Id = :recordId limit 1';
		String sQuery = sSelect + sName + sFrom + + objectName + sWhere;
		List<SObject> resultSet = Database.query(sQuery);
        
        // Return list of email addresses
        List<String> fieldList = splitString(fieldNames, ',');
        for (String fieldName: fieldList) {
        	String[] splitFieldName = splitString(fieldName, '\\.');
        		if (splitFieldName.size() == 1) {
				result.add((String)resultSet[0].get(splitFieldName[0]));            
        	} else if (splitFieldName.size() == 2) {
            	result.add((String)resultSet[0].getSObject(splitFieldName[0]).get(splitFieldName[1]));
        	}   
        }
        return result;
    }
    
    private static String[] splitString(String input, String delimiter) {
        if (String.isBlank(input)) {
            return null;
        } else {
            return input.split(delimiter);
        }
    }
    
    public static String getOrgWideEmailAddressId(String displayName) {
        OrgWideEmailAddress address = [SELECT Id, Address, DisplayName FROM OrgWideEmailAddress where DisplayName = :displayName];
        return address.id;
    }

    public static String getQueryStringAllFields(String objectName, String whereClause) {
        Set<String> fieldNames = SchemaUtil.getAllFieldNames(objectName);
        String selectFields = String.join(fieldNames, ',');
        String result = 'select ' + selectFields + ' from ' + objectName;
        if (String.isNotBlank(whereClause)) {
            result += ' where ' + whereClause;
        } 
        return result;
    }

    public static List<SObject> getQueryWithBinds(String queryString, Map<String, Object> bindMap) {
        return Database.queryWithBinds(queryString, bindMap, AccessLevel.USER_MODE);
    }

}