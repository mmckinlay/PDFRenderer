@IsTest
public class EmailUtilTest {

    @TestSetup
    public static void setup() {
        Account a = new Account();
        a.Name = 'Ricky Ponting';
        insert a;
        System.assertNotEquals(null, a.id);
    }
    
    @IsTest
    public static void test1() {
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 1 Template';
        et.DeveloperName = 'test1_email_template';
        et.TemplateType = 'Custom';
        et.FolderId = UserInfo.getUserId();
        insert et;
        System.assertNotEquals(null, et.id);
        Id templateId = EmailUtil.getTemplateIdByName(et.DeveloperName);
        System.assertEquals(et.id, templateId);
    }

    @IsTest
    public static void test2() {
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 2 Template';
        et.DeveloperName = 'test2_email_template';
        et.TemplateType = 'Custom';
        et.HtmlValue = '<html><b>Once a jolly swagman</b></html>';
        et.FolderId = UserInfo.getUserId();
        insert et;
        System.assertNotEquals(null, et.id);
        String htmlValue = EmailUtil.getEmailTemplateHtmlValue(et.DeveloperName);
        System.assertEquals(et.HtmlValue, htmlValue);
    }

    @IsTest
    public static void test3() {
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 3 Template';
        et.DeveloperName = 'test3_email_template';
        et.TemplateType = 'Custom';
        et.Body = 'Hello Test 3';
        et.FolderId = UserInfo.getUserId();
        insert et;
        System.assertNotEquals(null, et.id);
        String body = EmailUtil.getEmailTemplateBody(et.DeveloperName);
        System.assertEquals(et.Body, body);
    }

    @IsTest
    public static void test4() {
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 4 Template';
        et.DeveloperName = 'test4_email_template';
        et.TemplateType = 'custom';
        et.Body = 'Hello Test 4';
        et.HtmlValue = '<html><b>Once a jolly swagman</b></html>';
        et.FolderId = UserInfo.getUserId();
        et.Description = 'Test 4 Description';
        et.Subject = 'Test 4 Subject';
        insert et;
        System.assertNotEquals(null, et.id);
        EmailTemplate template = EmailUtil.getEmailTemplate(et.DeveloperName);
        System.assertEquals(et.IsActive, template.IsActive);
        System.assertEquals(et.Name, template.Name);
        System.assertEquals(et.DeveloperName, template.DeveloperName);
        System.assertEquals(et.TemplateType, template.TemplateType);
        System.assertEquals(et.Body, template.Body);
        System.assertEquals(et.HtmlValue, template.HtmlValue);
        System.assertEquals(et.FolderId, template.FolderId);
        System.assertEquals(et.Description, template.Description);
        System.assertEquals(et.Subject, template.Subject);
    }

    @IsTest
    public static void test5() {
        Account a = [select Id, Name from Account limit 1];
        System.assertNotEquals(null, a.id);
        System.assertNotEquals(null, a.Name);
        
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 5 Template';
        et.DeveloperName = 'test5_email_template';
        et.TemplateType = 'custom';
        et.Body = 'Hello Test 5';
        et.HtmlValue = '<html><b>{!Account.Name}</b></html>';
        et.FolderId = UserInfo.getUserId();
        et.Description = 'Test 5 Description';
        et.Subject = 'Test 5 Subject';
        insert et;
        System.assertNotEquals(null, et.id);
        
        Id who = a.id;
        Id what = null;
        String expected = '<html><b>' + a.Name + '</b></html>';
        
        String rendered = EmailUtil.renderTemplate(who, what, et.HtmlValue);
        System.assertEquals(expected, rendered);
    }
    
    
    @IsTest
    public static void test6() {
        Test.startTest();
        
        // Call your method that sends email
        //MyEmailClass.sendEmailMethod();
        
        Test.stopTest();
        
        // Assert that 1 email was sent
        //System.assertEquals(1, Limits.getEmailInvocations(), 'Email was not sent');
        
    }
}