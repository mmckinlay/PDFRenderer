@isTest
public class PDFRenererControllerTest {

    @TestSetup
    static void setup(){
        EmailTemplate et = new EmailTemplate();
        et.isActive = true;
        et.Name = 'Test 1 Template';
        et.DeveloperName = 'test1_email_template';
        et.TemplateType = 'Custom';
        et.HtmlValue = '<html><b>My Name is {!Account.Name}</b></html>';
        et.FolderId = UserInfo.getUserId();
        insert et;
        System.assertNotEquals(null, et.id);
    }

    @IsTest 
    public static void test1() {
        Account a = new Account();
        a.Name = 'Jeff Thompson';
        insert a;
        System.assertNotEquals(null, a.id);

        PageReference pageRef = Page.PDFRendererPage;
        Test.setCurrentPage(pageRef);

        ApexPages.currentPage().getParameters().put('id', a.id);
        ApexPages.currentPage().getParameters().put('templateName', 'test1_email_template');

        PDFRendererController controller = new PDFRendererController();

        String fileContent = controller.fileContent;

        System.assertNotEquals(null, fileContent);

    }
}