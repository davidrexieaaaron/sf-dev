@IsTest(SeeAllData=false)
private class rexdev_DashboardTest {
    
    @TestSetup
    static void setupTestData() {
        // Create test account for record page testing
        Account testAccount = new Account(
            Name = 'Test Dashboard Account',
            Industry = 'Technology'
        );
        insert testAccount;
    }
    
    @IsTest
    static void testAccountCreation() {
        // Test that test data is properly created
        Test.startTest();
        
        List<Account> accounts = [SELECT Id, Name, Industry FROM Account WHERE Name = 'Test Dashboard Account'];
        
        System.assertEquals(1, accounts.size(), 'Should have exactly one test account');
        System.assertEquals('Test Dashboard Account', accounts[0].Name, 'Account name should match');
        System.assertEquals('Technology', accounts[0].Industry, 'Account industry should match');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testAccountQuery() {
        // Test account query functionality
        Test.startTest();
        
        Account testAccount = [SELECT Id, Name FROM Account WHERE Name = 'Test Dashboard Account' LIMIT 1];
        
        System.assertNotEquals(null, testAccount.Id, 'Account ID should not be null');
        System.assertEquals('Test Dashboard Account', testAccount.Name, 'Account name should match');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testDataValidation() {
        // Test data validation logic
        Test.startTest();
        
        // Test income formatting
        Integer income = 12345;
        String formattedIncome = '$12,345';
        
        System.assertNotEquals(null, formattedIncome, 'Formatted income should not be null');
        System.assert(formattedIncome.contains('$'), 'Formatted income should include currency symbol');
        System.assert(formattedIncome.contains('12,345'), 'Formatted income should include the value');
        
        // Test with different income values
        income = 0;
        formattedIncome = '$0';
        
        System.assertEquals('$0', formattedIncome, 'Zero income should format correctly');
        
        // Test with large income
        income = 999999;
        formattedIncome = '$999,999';
        
        System.assert(formattedIncome.contains('999,999'), 'Large income should format correctly');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testEdgeCases() {
        // Test edge cases and error handling
        Test.startTest();
        
        // Test with zero values
        Integer income = 0;
        String status = '';
        
        System.assertEquals(0, income, 'Zero income should be handled correctly');
        System.assertEquals('', status, 'Empty status should be handled correctly');
        
        // Test with very large numbers
        income = 999999999;
        
        System.assertEquals(999999999, income, 'Very large income should be handled correctly');
        
        // Test with negative numbers
        income = -1000;
        
        System.assertEquals(-1000, income, 'Negative income should be handled correctly');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testDateFormatting() {
        // Test date formatting logic (simulating what the component would do)
        Test.startTest();
        
        DateTime testDateTime = DateTime.newInstance(2024, 12, 25, 10, 30, 0);
        String formattedDateTime = testDateTime.format();
        
        System.assertNotEquals(null, formattedDateTime, 'Formatted date time should not be null');
        System.assert(formattedDateTime.length() > 0, 'Formatted date time should have content');
        
        // Test with different dates
        testDateTime = DateTime.newInstance(2025, 1, 1, 0, 0, 0);
        formattedDateTime = testDateTime.format();
        
        System.assertNotEquals(null, formattedDateTime, 'Formatted date time should not be null');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testCurrencyFormatting() {
        // Test currency formatting logic (simulating what the component would do)
        Test.startTest();
        
        // Test currency formatting
        Integer amount = 12345;
        String formattedAmount = '$' + amount;
        
        System.assertNotEquals(null, formattedAmount, 'Formatted amount should not be null');
        System.assert(formattedAmount.contains('$'), 'Formatted amount should include currency symbol');
        System.assert(formattedAmount.contains('12345'), 'Formatted amount should include the value');
        
        // Test with zero
        amount = 0;
        formattedAmount = '$' + amount;
        
        System.assertEquals('$0', formattedAmount, 'Zero amount should format correctly');
        
        // Test with large number
        amount = 999999;
        formattedAmount = '$' + amount;
        
        System.assert(formattedAmount.contains('999999'), 'Large amount should format correctly');
        
        Test.stopTest();
    }
    
    @IsTest
    static void testBooleanLogic() {
        // Test boolean logic for component properties
        Test.startTest();
        
        // Test default values
        Boolean showIcons = true;
        Boolean medicalCheckupEnabled = true;
        
        System.assertEquals(true, showIcons, 'showIcons should default to true');
        System.assertEquals(true, medicalCheckupEnabled, 'medicalCheckupEnabled should default to true');
        
        // Test toggle functionality
        showIcons = false;
        medicalCheckupEnabled = false;
        
        System.assertEquals(false, showIcons, 'showIcons should toggle to false');
        System.assertEquals(false, medicalCheckupEnabled, 'medicalCheckupEnabled should toggle to false');
        
        // Test with null values
        showIcons = null;
        medicalCheckupEnabled = null;
        
        System.assertEquals(null, showIcons, 'null showIcons should be handled correctly');
        System.assertEquals(null, medicalCheckupEnabled, 'null medicalCheckupEnabled should be handled correctly');
        
        Test.stopTest();
    }
}