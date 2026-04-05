@isTest
public class MockPDFConfigurationDAOTest {

    @IsTest
    public static void test1() {
        String actionName = 'UnitTest1';
        String notActionName = 'not action name';
        List<PDF_Configuration__mdt> configs = new List<PDF_Configuration__mdt>();
        PDF_Configuration__mdt cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1.0';
        cfg.Action_Name__c = actionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1.0';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';        
        configs.add(cfg);

        cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1.1';
        cfg.Action_Name__c = actionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1.1';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';        
        configs.add(cfg);

        cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1.2';
        cfg.Action_Name__c = notActionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1.2';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';        
        configs.add(cfg);

        cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1.3';
        cfg.Action_Name__c = notActionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1.3';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';        
        configs.add(cfg);

        cfg = new PDF_Configuration__mdt();
        cfg.Active__c = true;
        cfg.Append_Date_To_Filename__c = false;
        cfg.Content_Template_Name__c = 'test1_email_template';
        cfg.DeveloperName = 'UnitTest1.4';
        cfg.Action_Name__c = notActionName;
        cfg.Filename__c = 'UnitTest1.pdf';
        cfg.MasterLabel = 'UnitTest1.4';
        cfg.Link_File_To_Who_Object__c = true;
        cfg.Content_Title__c = 'UnitTest1';
        cfg.WhoId__c = 'recordId';
        cfg.Content_Title__c = 'UnitTest1';        
        configs.add(cfg);

        MockPDFConfigurationDAO mock = new MockPDFConfigurationDAO(configs);
        List<PDF_Configuration__mdt> result = mock.getConfigurationByActionName(actionName);

        System.assertEquals(2, result.size());
        System.assertEquals(configs[0].DeveloperName, result[0].DeveloperName);
        System.assertEquals(configs[1].DeveloperName, result[1].DeveloperName);
    }
}