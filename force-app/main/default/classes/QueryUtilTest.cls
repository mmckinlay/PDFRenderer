/**
 *
 */
@isTest
private class QueryUtilTest {

    @IsTest
    public static void test1() {
        Account a = new Account();
        a.Name = 'Test 1 Account';
        insert a;
        System.assertNotEquals(null, a.id);
        
        Contact c = new Contact();
        c.FirstName = 'Test1';
        c.LastName = 'Contact';
        c.Email = 'test1@mail.com';
        c.AccountId = a.id;
        insert c;
        System.assertNotEquals(null, c.id);
        
        String result = QueryUtil.getValueFromField(c.id, 'Email');
        System.assertEquals(c.Email, result);
        result = QueryUtil.getValueFromField(c.id, 'Account.Name');
        System.assertEquals(a.Name, result);
    }
    
    @IsTest
    public static void test2() {
        Account a = new Account();
        a.Name = 'Test 2 Account';
        insert a;
        System.assertNotEquals(null, a.id);
        
        Contact c = new Contact();
        c.FirstName = 'Test2';
        c.LastName = 'Contact';
        c.Email = 'test2@mail.com';
        c.AccountId = a.id;
        insert c;
        System.assertNotEquals(null, c.id);
        
        String fields = 'Email,Account.Name';
        List<String> result = QueryUtil.getValuesFromFieldList(c.id, fields);
        System.assertEquals(2, result.size());
        System.assertEquals(c.Email, result[0]);
        System.assertEquals(a.Name, result[1]);
    }

    @IsTest
    public static void test3() {
        String whereClause = 'Name = :name';
        String result = QueryUtil.getQueryStringAllFields('Account', whereClause);
        System.assert(result.startsWith('select'));
        System.assert(result.contains('Account'));
        System.assert(result.endsWith(whereClause));
    }

    @IsTest
    public static void test4() {
        String queryString = 'select Name, AccountSource from Account where AccountSource = :source';
        Map<String, Object> bindMap = new Map<String, Object>();
        bindMap.put('source', 'Web');
        List<Account> accounts = new List<Account>();
        for (Integer i=0;i<10;i++) {
            accounts.add(new Account(Name = 'My Web Name', AccountSource='Web'));
            accounts.add(new Account(Name = 'My Other Name', AccountSource='Other'));
        }
        insert accounts;
        List<Account> result = QueryUtil.getQueryWithBinds(queryString, bindMap);
        System.assertEquals(10, result.size());
        for (Account a: result) {
            System.assertEquals('Web', a.AccountSource);
            System.assertEquals('My Web Name', a.Name);
        }
    }

}