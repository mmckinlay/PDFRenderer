public class MockPDFConfigurationDAO extends PDFConfigurationDAO {
    
    private List<PDF_Configuration__mdt> configs = null;

    public MockPDFConfigurationDAO(List<PDF_Configuration__mdt> configs) {
        this.configs = configs;
    }
    
    public override List<PDF_Configuration__mdt> getConfigurationByActionName(String actionName) {
        List<PDF_Configuration__mdt> result = new List<PDF_Configuration__mdt>();
        for (PDF_Configuration__mdt config: configs) {
            if (config.Action_Name__c.equals(actionName)) {
                result.add(config);
            }
        }
        return result;
    }
}