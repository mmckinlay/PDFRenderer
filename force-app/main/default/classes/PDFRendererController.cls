public class PDFRendererController {

    private String recordId;
    private String templateName;
    private EmailTemplate template;
    public String fileContent {get; set;}

    public PDFRendererController() {
        recordId = ApexPages.currentPage().getParameters().get('id');
        templateName = ApexPages.currentPage().getParameters().get('templateName');
        execute();
    }
    
    @TestVisible
    private void execute() {
        String htmlValue = EmailUtil.getEmailTemplateHtmlValue(templateName);
        fileContent = EmailUtil.renderTemplate(recordId, null, htmlValue);
    }
}