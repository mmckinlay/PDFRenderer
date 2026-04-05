/**
 * 
 */
public with sharing class PDFAction implements Queueable {

    @InvocableVariable(label='Object Action Name' description='Fully qualified Object.Action_Name')
    public String actionName;
    @InvocableVariable(label='Flow recordId' description='Flow recordId')
    public String recordId;     

    public PDFAction() {
    }

    public PDFAction(String actionName, String recordId) {
        this.actionName = actionName;
        this.recordId = recordId;
    }

    public void execute(QueueableContext context) {
        PDFRenderer.generate(this);
    }

}