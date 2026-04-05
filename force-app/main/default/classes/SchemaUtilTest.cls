@IsTest
public without sharing class SchemaUtilTest {
    public SchemaUtilTest() {

    }

    @TestSetup
    public static void setup(){
        
    }

    @IsTest
    public static void test1() {
        Account a = new Account();
        a.Name = 'Bill Ponsford';
        insert a;
        System.assertNotEquals(null, a.id);

        String objectName = SchemaUtil.getObjectNameById(a.id);
        System.assertEquals('Account', objectName);
    }

    @IsTest
    public static void test2() {
        Id testId = null;
        String objectName = SchemaUtil.getObjectNameById(testId);
        System.assertEquals(null, objectName);
       
    }
}