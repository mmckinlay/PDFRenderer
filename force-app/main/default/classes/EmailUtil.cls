public class EmailUtil {

    public static Id getTemplateIdByName(String templateName) {
        try {
            EmailTemplate template = [select Id from EmailTemplate where DeveloperName = :templateName];
            return template.Id;
        } catch (Exception e) {
            return null;
        }
    }
    
    public static String getEmailTemplateHtmlValue(String templateName) {
        try {
            EmailTemplate template = [select Id, HtmlValue from EmailTemplate where DeveloperName = :templateName];
            return template.HtmlValue;
        } catch (Exception e) {
            return null;
        }
    }
    
    public static String getEmailTemplateBody(String templateName) {
        try {
            EmailTemplate template = [select Id, Body from EmailTemplate where DeveloperName = :templateName];
            return template.Body;
        } catch (Exception e) {
            return null;
        }
    }
    
    public static EmailTemplate getEmailTemplate(String templateName) {
        try {
            EmailTemplate template = [select Id, DeveloperName, HtmlValue, Body, Description, 
                                      Subject, IsActive, Name, FolderId, TemplateType
                                      from EmailTemplate where DeveloperName = :templateName];
            return template;
        } catch (Exception e) {
            return null;
        }
    } 
    
    public static String renderTemplate(Id who, Id what, String body) {
        List<Messaging.RenderEmailTemplateBodyResult> res = Messaging.renderEmailTemplate(who, what, new List<String>{body});
        return res[0].getMergedBody();        
    }
    
    // TO DO - need to get email addresses from the config and set to,cc and bcc. Note: config stores field names not actuall email addresses
    // need to use getEmailAddressesFromFieldList to find the values of the fields
    public static void sendEmail(Id recordId, PDF_Configuration__mdt config, EmailTemplate template, Blob attachment) {
        Messaging.reserveSingleEmailCapacity(1);
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();

        // Strings to hold the email addresses to which you are sending the email.
        String[] toAddresses = QueryUtil.getValuesFromFieldList(recordId, config.Email_To__c);
        String[] ccAddresses = QueryUtil.getValuesFromFieldList(recordId, config.Email_CC__c);
        String[] bccAddresses = QueryUtil.getValuesFromFieldList(recordId, config.Email_BCC__c);
        

        // Assign the addresses for the To and CC lists to the mail object.
        if (config.Use_Org_Wide_Email_Address__c) {
            Id orgWideEmailAddressId = QueryUtil.getOrgWideEmailAddressId(config.Org_Wide_Email_Address_Display_Name__c);
        	mail.setOrgWideEmailAddressId(orgWideEmailAddressId);          
        }
        mail.setToAddresses(toAddresses);
        mail.setCcAddresses(ccAddresses);
        mail.setBccAddresses(bccAddresses);

        // Specify the name used as the display name.
        // When using an OrgWideEmailAddress, the sender display name is used from that record
        // and cannot be set using this method
        //mail.setSenderDisplayName('Centre For Dreams');

        // Specify the subject line for your email address.
        mail.setSubject(template.Subject);

        // Specify the content of the email. Either HTML or plain text
        if (config.Email_Body_Type__c.equals('Text')) {
        	mail.setPlainTextBody(template.Body);           
        } else {
        	mail.setHtmlBody(template.HtmlValue);
        }

        Messaging.EmailFileAttachment efa = new Messaging.EmailFileAttachment();
        efa.setFilename(config.Filename__c);
        efa.setBody(attachment);
        mail.setFileAttachments(new Messaging.EmailFileAttachment[]{efa});
        
        // Send the email you have created.
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });    
    }
}