public class PDFRenderer {
    // The size of the input List MUST equal the size of the result List else a fault is returned
    @InvocableMethod(label='Generate PDF' description='Generate PDF')
    public static List<String> generate(List<PDFAction> actions) {
        List<String> result = new List<String>();
        for (PDFAction action: actions) {
            result.add(generate(action));
        }
        return result;
    }

    public static String generate(PDFAction action) {
        try {
            List<PDF_Configuration__mdt> configs = PDFConfigurationDAOFactory.getInstance().getConfigurationByActionName(action.actionName);
            for (PDF_Configuration__mdt config: configs) {
               generate(config, action.recordId);
            }
            return 'success';
        } catch (Exception ex) {
            return ex.getMessage();
        }
    }

    public static Id generateAsync(PDFAction action) {
        return System.enqueueJob(action);
    }
    
    public static void generate(PDF_Configuration__mdt config, String recordId) {
        Id whoId = getWhoId(config.WhoId__c, recordId);
        Id whatId = getWhatId(config.WhatId__c, recordId);
        Blob content = generatePdf(whoId, whatId, config);
        if (config.Link_File_to_Who_Object__c || config.Link_File_to_What_Object__c) { 
            FileUtil.insertContentVersionAndLink(content, config.Content_Title__c, config.Filename__c, new List<Id>{whoId, whatId});
        } else {
            FileUtil.insertContentVersion(content, config.Content_Title__c, config.Filename__c);            
        }
    }

    private static String renderTemplate(Id who, Id what, PDF_Configuration__mdt config) {
        String htmlValue = EmailUtil.getEmailTemplateHtmlValue(config.Content_Template_Name__c);
        return EmailUtil.renderTemplate(who, what, htmlValue);
    }
    
    private static Blob generatePdf(Id who, Id what, PDF_Configuration__mdt config) {
        if (Test.isRunningTest()) {
            String value = renderTemplate(who, what, config);
            return Blob.toPdf(value);
        } else {
        	PageReference ref = 
            	new PageReference('/apex/PDFRendererPage?id=' + who + '&templateName=' + config.Content_Template_Name__c);
        	return ref.getContentAsPdf();   
    	}
    }
    
    // If PDF_Configuration__mdt specifies 'recordId' or 'Id' then use the recordId
    // If PDF_Configuration__mdt specifies a value, then get the Id using that value.
    // If PDF_Configuration__mdt specifies blank then leave blank.
    private static Id getWhoId(String who, String recordId) {
        if ('recordId'.equals(who) || 'Id'.equals(who)) {
            return recordId;
        }
        if (who != null && !who.trim().equals('')) {
            return getIdRelativeToRecordId(recordId, who);
        }
        return null;
    }
    
    private static Id getWhatId(String what, String recordId) {
        if ('recordId'.equals(what) || 'Id'.equals(what)) {
            return recordId;
        }
        if (what != null && !what.trim().equals('')) {
            return getIdRelativeToRecordId(recordId, what);
        }
        return null;
    }
    
    // to do: generalize the current call to EmailUtil
    private static Id getIdRelativeToRecordId(Id recordId, String relationship) {
        return QueryUtil.getValueFromField(recordId, relationship);
    }

}