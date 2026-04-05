@IsTest
public class PDFRendererTest {

    @TestSetup
    public static void setup() {        
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 1 Template';
        et.DeveloperName = 'test1_email_template';
        et.TemplateType = 'Custom';
        et.HtmlValue = '<html><b>My Name is {!Account.Name}</b></html>';
        et.FolderId = UserInfo.getUserId();
        insert et;
        System.assertNotEquals(null, et.id);
        String htmlValue = EmailUtil.getEmailTemplateHtmlValue(et.DeveloperName);
        System.assertEquals(et.HtmlValue, htmlValue);
        
        EmailTemplate et2 = new EmailTemplate();
        et2.isActive = true;
        et2.Name = 'Test 2 Template';
        et2.DeveloperName = 'test2_email_template';
        et2.TemplateType = 'Custom';
        et2.HtmlValue = '<html><b>My Name is {!Account.Name}</b></html>';
        et2.FolderId = UserInfo.getUserId();
        insert et2;
        System.assertNotEquals(null, et2.id);
        String htmlValue2 = EmailUtil.getEmailTemplateHtmlValue(et2.DeveloperName);
        System.assertEquals(et2.HtmlValue, htmlValue2);
        
        EmailTemplate et3a = new EmailTemplate();
        et3a.isActive = true;
        et3a.Name = 'Test 3a Template';
        et3a.DeveloperName = 'test3a_email_template';
        et3a.TemplateType = 'Custom';
        et3a.HtmlValue = '<html><b>My Name is {!Account.Name}</b></html>';
        et3a.FolderId = UserInfo.getUserId();
        insert et3a;
        System.assertNotEquals(null, et3a.id);
        String htmlValue3a = EmailUtil.getEmailTemplateHtmlValue(et3a.DeveloperName);
        System.assertEquals(et3a.HtmlValue, htmlValue3a);
        
        EmailTemplate et3b = new EmailTemplate();
        et3b.isActive = true;
        et3b.Name = 'Test 3ba Template';
        et3b.DeveloperName = 'test3b_email_template';
        et3b.TemplateType = 'Custom';
        et3b.HtmlValue = '<html><b>My Name is {!Account.Name}</b></html>';
        et3b.FolderId = UserInfo.getUserId();
        insert et3b;
        System.assertNotEquals(null, et3b.id);
        String htmlValue3b = EmailUtil.getEmailTemplateHtmlValue(et3b.DeveloperName);
        System.assertEquals(et3b.HtmlValue, htmlValue3b);
        
    }
    
    @IsTest
    public static void test1() {
        // Setup records must be created in @TestSetup method to avoid mixed DML error
        String actionName = 'UnitTest1';
        PDF_Configuration__mdt cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1';
        cfg.Action_Name__c = actionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';
        
        List<PDF_Configuration__mdt> configs = new List<PDF_Configuration__mdt>();
        configs.add(cfg);
        PDFConfigurationDAOFactory.configs = configs;
        
        Account a = new Account();
        a.Name = 'David Boon';
        insert a;
        System.assertNotEquals(null, a.id);
        
        PDFAction action = new PDFAction();
        action.recordId = a.id;
        action.actionName = actionName;
        
        // Test
        PDFRenderer.generate(action);
        
        // Check results
        ContentVersion cv = [select id, Title, PathOnClient, VersionData, ContentDocumentId from ContentVersion limit 1];
        ContentDocumentLink cdl = [select id, ContentDocumentId, LinkedEntityId 
                                   from ContentDocumentLink where ContentDocumentId = :cv.ContentDocumentId limit 1];
        System.assertEquals(a.id, cdl.LinkedEntityId);
        System.assertEquals(cdl.ContentDocumentId, cv.ContentDocumentId);
        System.assertEquals(cfg.Filename__c, cv.PathOnClient);
        System.assertEquals(cfg.Content_Title__c, cv.Title);
    }
    
    @IsTest
    public static void test2() {
        // Setup records must be created in @TestSetup method to avoid mixed DML error
        String actionName = 'UnitTest2';
        PDF_Configuration__mdt cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test2_email_template';
        cfg.DeveloperName = 'UnitTest2';
        cfg.Action_Name__c = actionName;
        cfg.Filename__c = 'UnitTest2.pdf';
        cfg.MasterLabel = 'UnitTest2';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest2';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';
        
        List<PDF_Configuration__mdt> configs = new List<PDF_Configuration__mdt>();
        configs.add(cfg);
        PDFConfigurationDAOFactory.configs = configs;
        
        Account a = new Account();
        a.Name = 'Glenn McGrath';
        insert a;
        System.assertNotEquals(null, a.id);
        
        PDFAction action = new PDFAction();
        action.recordId = a.id;
        action.actionName = actionName;
        
        // Test
        PDFRenderer.generate(new List<PDFAction>{action});
        
        // Check results
        ContentVersion cv = [select id, Title, PathOnClient, VersionData, ContentDocumentId from ContentVersion limit 1];
        ContentDocumentLink cdl = [select id, ContentDocumentId, LinkedEntityId 
                                   from ContentDocumentLink where ContentDocumentId = :cv.ContentDocumentId limit 1];
        System.assertEquals(a.id, cdl.LinkedEntityId);
        System.assertEquals(cdl.ContentDocumentId, cv.ContentDocumentId);
        System.assertEquals(cfg.Filename__c, cv.PathOnClient);
        System.assertEquals(cfg.Content_Title__c, cv.Title);
    }
    
    @IsTest
    public static void test3() {
        // Setup records must be created in @TestSetup method to avoid mixed DML error
        String actionName = 'UnitTest3';
                
        List<PDF_Configuration__mdt> configs = new List<PDF_Configuration__mdt>();
        PDFConfigurationDAOFactory.configs = configs;
        // Use 2 PDF Configurations for this action

        PDF_Configuration__mdt cfg_0 = new PDF_Configuration__mdt();
        cfg_0.Active__c = true;
        cfg_0.Append_Date_To_Filename__c = false;
        cfg_0.Content_Template_Name__c = 'test3a_email_template';
        cfg_0.DeveloperName = 'UnitTest3a';
        cfg_0.Action_Name__c = actionName;
        cfg_0.Filename__c = 'UnitTest3a.pdf';
        cfg_0.MasterLabel = 'UnitTest3a';
        cfg_0.Link_File_To_Who_Object__c = true;
        cfg_0.Content_Title__c = 'UnitTest3a';
        cfg_0.WhoId__c = 'recordId';
        cfg_0.Content_Title__c = 'UnitTest3a';
        configs.add(cfg_0);
        
        PDF_Configuration__mdt cfg_1 = new PDF_Configuration__mdt();
        cfg_1.Active__c = true;
        cfg_1.Append_Date_To_Filename__c = false;
        cfg_1.Content_Template_Name__c = 'test3b_email_template';
        cfg_1.DeveloperName = 'UnitTest3b';
        cfg_1.Action_Name__c = actionName;
        cfg_1.Filename__c = 'UnitTest3b.pdf';
        cfg_1.MasterLabel = 'UnitTest3b';
        cfg_1.Link_File_To_Who_Object__c = true;
        cfg_1.Content_Title__c = 'UnitTest3b';
        cfg_1.WhoId__c = 'recordId';
        cfg_1.Content_Title__c = 'UnitTest3b';
        configs.add(cfg_1);
        
        Account a = new Account();
        a.Name = 'Steve Smith';
        insert a;
        System.assertNotEquals(null, a.id);
        
        PDFAction action = new PDFAction();
        action.recordId = a.id;
        action.actionName = actionName;
        
        // Test
        PDFRenderer.generate(action);
        
        // Check results
        List<ContentVersion> cv = [select id, Title, PathOnClient, VersionData, ContentDocumentId from ContentVersion order by Title];
        System.assertEquals(2, cv.size());
        ContentDocumentLink cdl = [select id, ContentDocumentId, LinkedEntityId 
                                   from ContentDocumentLink where ContentDocumentId = :cv[0].ContentDocumentId limit 1];
        
        System.assertEquals(a.id, cdl.LinkedEntityId);
        System.assertEquals(cdl.ContentDocumentId, cv[0].ContentDocumentId);
        System.assertEquals(cfg_0.Filename__c, cv[0].PathOnClient);
        System.assertEquals(cfg_0.Content_Title__c, cv[0].Title);
        
        cdl = [select id, ContentDocumentId, LinkedEntityId 
                                   from ContentDocumentLink where ContentDocumentId = :cv[1].ContentDocumentId limit 1];
        System.assertEquals(a.id, cdl.LinkedEntityId);
        System.assertEquals(cdl.ContentDocumentId, cv[1].ContentDocumentId);
        System.assertEquals(cfg_1.Filename__c, cv[1].PathOnClient);
        System.assertEquals(cfg_1.Content_Title__c, cv[1].Title);
        
    }

}