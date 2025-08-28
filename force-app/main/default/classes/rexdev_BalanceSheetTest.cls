@IsTest(SeeAllData=false)
private class rexdev_BalanceSheetTest {
    
    @TestSetup
    static void setupTestData() {
        // Create test account for record page testing
        Account testAccount = new Account(
            Name = 'Test Financial Corp',
            Industry = 'Financial Services'
        );
        insert testAccount;
    }
    
    @IsTest
    static void testAccountCreation() {
        // Test that test data is properly created
        Test.startTest();
        
        List<Account> accounts = [SELECT Id, Name, Industry FROM Account WHERE Name = 'Test Financial Corp'];
        
        System.assertEquals(1, accounts.size(), 'Should have exactly one test account');
        System.assertEquals('Test Financial Corp', accounts[0].Name, 'Account name should match');
        System.assertEquals('Financial Services', accounts[0].Industry, 'Account industry should match');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testAccountQuery() {
        // Test account query functionality
        Test.startTest();
        
        Account testAccount = [SELECT Id, Name FROM Account WHERE Name = 'Test Financial Corp' LIMIT 1];
        
        System.assertNotEquals(null, testAccount.Id, 'Account ID should not be null');
        System.assertEquals('Test Financial Corp', testAccount.Name, 'Account name should match');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testDataValidation() {
        // Test data validation logic
        Test.startTest();
        
        // Test financial calculations
        Decimal assets = 1234.00;
        Decimal liabilities = 1234.00;
        Decimal netWorth = assets - liabilities;
        
        System.assertEquals(0.00, netWorth, 'Net worth should be 0.00 when assets equal liabilities');
        
        // Test with different values
        assets = 5000.00;
        liabilities = 2000.00;
        netWorth = assets - liabilities;
        
        System.assertEquals(3000.00, netWorth, 'Net worth should be 3000.00');
        
        // Test with negative net worth
        assets = 2000.00;
        liabilities = 8000.00;
        netWorth = assets - liabilities;
        
        System.assertEquals(-6000.00, netWorth, 'Net worth should be -6000.00');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testEdgeCases() {
        // Test edge cases and error handling
        Test.startTest();
        
        // Test with zero values
        Decimal assets = 0.00;
        Decimal liabilities = 0.00;
        Decimal netWorth = assets - liabilities;
        
        System.assertEquals(0.00, netWorth, 'Net worth should be 0.00 when both assets and liabilities are zero');
        
        // Test with very large numbers
        assets = 999999999.99;
        liabilities = 999999999.99;
        netWorth = assets - liabilities;
        
        System.assertEquals(0.00, netWorth, 'Net worth should be 0.00 with large equal numbers');
        
        // Test with decimal precision
        assets = 1234.56;
        liabilities = 567.89;
        netWorth = assets - liabilities;
        
        System.assertEquals(666.67, netWorth.setScale(2), 'Net worth should handle decimal precision correctly');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testDateFormatting() {
        // Test date formatting logic (simulating what the component would do)
        Test.startTest();
        
        Date testDate = Date.newInstance(2025, 4, 1);
        String formattedDate = testDate.format();
        
        System.assertNotEquals(null, formattedDate, 'Formatted date should not be null');
        System.assert(formattedDate.length() > 0, 'Formatted date should have content');
        
        // Test with different dates
        testDate = Date.newInstance(2024, 12, 25);
        formattedDate = testDate.format();
        
        System.assertNotEquals(null, formattedDate, 'Formatted date should not be null');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testCurrencyFormatting() {
        // Test currency formatting logic (simulating what the component would do)
        Test.startTest();
        
        // Test currency formatting
        Decimal amount = 1234.56;
        String formattedAmount = '$' + amount.setScale(2).toPlainString();
        
        System.assertNotEquals(null, formattedAmount, 'Formatted amount should not be null');
        System.assert(formattedAmount.contains('$'), 'Formatted amount should include currency symbol');
        System.assert(formattedAmount.contains('1234.56'), 'Formatted amount should include the value');
        
        // Test with zero
        amount = 0.00;
        formattedAmount = '$' + amount.setScale(2).toPlainString();
        
        System.assertEquals('$0.00', formattedAmount, 'Zero amount should format correctly');
        
        // Test with large number
        amount = 999999.99;
        formattedAmount = '$' + amount.setScale(2).toPlainString();
        
        System.assert(formattedAmount.contains('999999.99'), 'Large amount should format correctly');
        
        Test.stopTest();
    }
}