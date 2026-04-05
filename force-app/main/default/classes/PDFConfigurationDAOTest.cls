/**
 */
@isTest
public class PDFConfigurationDAOTest {

    /**
     * We use SeeAllData=true because we cannot insert custom metadata in unit tests.
     */
    @isTest(SeeAllData = true)
    static void test1() {
        PDFConfigurationDAO dao = new PDFConfigurationDAO();
        // Get one metadata record, and then get all the metadata records with the same Action Name
        List<PDF_Configuration__mdt> configs = [select Action_Name__c from PDF_Configuration__mdt limit 1];
        if (configs.size() > 0) {
            String actionName = configs[0].Action_Name__c;
            configs = [select Action_Name__c, DeveloperName from PDF_Configuration__mdt where Action_Name__c = :actionName];
            List<PDF_Configuration__mdt> result = dao.getConfigurationByActionName(actionName);
            System.assertEquals(configs.size(), result.size());
            for (PDF_Configuration__mdt config: result) {
                System.assertEquals(actionName, config.Action_Name__c);
            }
        }
    }
}