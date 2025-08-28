@IsTest(SeeAllData=false)
private class rexdev_AccountControllerTest {
    @IsTest
    static void getTopAccounts_returnsPaginatedResults() {
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < 25; i++) {
            accounts.add(new Account(Name = 'Acct ' + String.valueOf(25 - i), AccountNumber = 'ACC' + String.valueOf(25 - i)));
        }
        insert accounts;

        Test.startTest();
        List<Account> firstPage = rexdev_AccountController.getTopAccounts(0, 10);
        List<Account> secondPage = rexdev_AccountController.getTopAccounts(10, 10);
        List<Account> thirdPage = rexdev_AccountController.getTopAccounts(20, 10);
        Test.stopTest();

        System.assertEquals(10, firstPage.size(), 'First page should return 10 records');
        System.assertEquals(10, secondPage.size(), 'Second page should return 10 records');
        System.assertEquals(5, thirdPage.size(), 'Third page should return 5 records');
        
        // Verify sorted ascending by Name
        for (Integer i = 1; i < firstPage.size(); i++) {
            System.assert(firstPage[i - 1].Name <= firstPage[i].Name, 'Results should be sorted by Name ASC');
        }
        
        // Verify only expected fields are returned
        for (Account acc : firstPage) {
            System.assertNotEquals(null, acc.Id, 'Id should be populated');
            System.assertNotEquals(null, acc.Name, 'Name should be populated');
            System.assertNotEquals(null, acc.AccountNumber, 'AccountNumber should be populated');
        }
    }

    @IsTest
    static void getTotalAccountCount_returnsCorrectCount() {
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < 15; i++) {
            accounts.add(new Account(Name = 'Test Account ' + i, AccountNumber = 'TEST' + i));
        }
        insert accounts;

        Test.startTest();
        Integer totalCount = rexdev_AccountController.getTotalAccountCount();
        Test.stopTest();

        System.assertEquals(15, totalCount, 'Should return total count of 15 accounts');
    }

    @IsTest
    static void searchAccounts_returnsPaginatedMatches() {
        // Setup
        Account a1 = new Account(Name = 'Acme Alpha', AccountNumber = 'A001');
        Account a2 = new Account(Name = 'Beta Corp', AccountNumber = 'B002');
        Account a3 = new Account(Name = 'Acme Beta', AccountNumber = 'A003');
        Account a4 = new Account(Name = 'Acme Gamma', AccountNumber = 'A004');
        Account a5 = new Account(Name = 'Acme Delta', AccountNumber = 'A005');
        insert new List<Account>{ a1, a2, a3, a4, a5 };

        Test.startTest();
        List<Account> firstPage = rexdev_AccountController.searchAccounts('Acme', 0, 2);
        List<Account> secondPage = rexdev_AccountController.searchAccounts('Acme', 2, 2);
        Test.stopTest();

        System.assertEquals(2, firstPage.size(), 'First page should return 2 Acme accounts');
        System.assertEquals(2, secondPage.size(), 'Second page should return 2 Acme accounts');
        
        for (Account a : firstPage) {
            System.assert(a.Name.contains('Acme'), 'Each returned account should contain the term');
            System.assertNotEquals(null, a.AccountNumber, 'AccountNumber should be selected');
        }
    }

    @IsTest
    static void getSearchResultCount_returnsCorrectCount() {
        insert new Account(Name = 'Acme Test', AccountNumber = 'AT001');

        Test.startTest();
        Integer searchCount = rexdev_AccountController.getSearchResultCount('Acme');
        Integer noMatchCount = rexdev_AccountController.getSearchResultCount('Zeta');
        Test.stopTest();

        System.assertEquals(1, searchCount, 'Should return count of 1 for Acme search');
        System.assertEquals(0, noMatchCount, 'Should return count of 0 for no matches');
    }

    @IsTest
    static void searchAccounts_returnsEmpty_whenBlankOrNoMatches() {
        insert new Account(Name = 'Gamma LLC', AccountNumber = 'G001');

        Test.startTest();
        List<Account> blank = rexdev_AccountController.searchAccounts('', 0, 10);
        List<Account> none = rexdev_AccountController.searchAccounts('Zeta', 0, 10);
        Test.stopTest();

        System.assertEquals(0, blank.size(), 'Blank term should return empty list');
        System.assertEquals(0, none.size(), 'No matches should return empty list');
    }
}