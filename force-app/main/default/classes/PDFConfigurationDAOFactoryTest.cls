@isTest
public class PDFConfigurationDAOFactoryTest {

    @IsTest 
    public static void test1() {
        PDFConfigurationDAO dao = PDFConfigurationDAOFactory.getInstance();
        String className = String.valueOf(dao);
        System.assert(className.startsWith('MockPDFConfigurationDAO'));
    }
}