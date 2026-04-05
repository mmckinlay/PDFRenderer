@IsTest
public class FileUtilTest {

    @IsTest
    public static void test1() {
        String title = 'Content Title';
        String filename = 'Test1.pdf';
        Blob content = Blob.toPdf('Test 1 Content');
        Id result = FileUtil.insertContentVersion(content, title, filename);
        System.assertNotEquals(null, result);
        ContentVersion cv = [select Title, PathOnClient, VersionData from ContentVersion where id = :result];
        System.assertEquals(title, cv.Title);
        System.assertEquals(filename, cv.PathOnClient);
        System.assertEquals(content.size(), cv.VersionData.size());        
    }

    @IsTest
    public static void test2() {
        String title = 'Content Title';
        String filename = 'Test2';
        Blob content = Blob.valueOf('Test 2 Content');
        Id result = FileUtil.insertContentVersion(content, title, filename);
        System.assertNotEquals(null, result);
        ContentVersion cv = [select Title, PathOnClient, VersionData from ContentVersion where id = :result];
        System.assertEquals(title, cv.Title);
        System.assertEquals(filename, cv.PathOnClient);
        System.assertEquals(content.toString(), cv.VersionData.toString());        
    }

    @IsTest
    public static void test3() {
        Account a = new Account();
        a.Name = 'Test 3 account';
        insert a;
        System.assertNotEquals(null, a.id);
        String title = 'Test 3 Content Title';
        String filename = 'Test3.pdf';
        Blob content = Blob.toPdf('Test 3 Content');
        List<Id> result = FileUtil.insertContentVersionAndLink(content, title, filename, new List<Id>{a.id});
        System.assertEquals(1, result.size());
        Id cdlId = result[0];
		ContentDocumentLink cdl = [select ContentDocumentId, LinkedEntityId from ContentDocumentLink where id = :cdlId];
        System.assertEquals(a.id, cdl.LinkedEntityId);
        ContentVersion cvObj = [select ContentDocumentId from ContentVersion where Title = :title];
        System.assertEquals(cdl.ContentDocumentId, cvObj.ContentDocumentId);
    }
}