/**
 * Return an instance of PDFConfigurationDAO to support the running context
 */
public class PDFConfigurationDAOFactory {
    public static List<PDF_Configuration__mdt> configs = new List<PDF_Configuration__mdt>();

    public static PDFConfigurationDAO getInstance() {
        if (Test.isRunningTest()) {
            return new MockPDFConfigurationDAO(configs);
        } else {
            return new PDFConfigurationDAO();
        }
    }
}