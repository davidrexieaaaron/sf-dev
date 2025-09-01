/**
 * @description         : Apex controller for Account search and display
 * @author             : The-Coder
 * @group              : Account Management  
 * @last modified on   : 08-28-2025
 * @last modified by   : The-Coder
**/
public with sharing class rexdev_AccountSearchController {
    
    // Constants for query limits and field sets
    private static final Integer QUERY_LIMIT = 10;
    private static final Set<String> VALID_SORT_FIELDS = new Set<String>{'Name', 'BillingCountry', 'Phone'};
    
    
    /**
     * @description Searches Account records based on the provided search key.
     *              Results are filtered by Account Name and ordered ascending.
     * @param searchKey Search term for Account name filtering (can be empty)
     * @return List<Account> Matching Account records with standard fields
     * @throws AuraHandledException If search operation fails
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccounts(String searchKey) {
        try {
            searchKey = String.isBlank(searchKey) ? '' : searchKey.trim();
            
            String baseQuery = 'SELECT Id, Name, Phone, BillingStreet, BillingCity, ' +
                             'BillingState, BillingCountry, Website ' +
                             'FROM Account ';
            
            if (!String.isBlank(searchKey)) {
                searchKey = '%' + searchKey + '%';
                baseQuery += 'WHERE Name LIKE \'' + searchKey + '\' ';
            }
            
            baseQuery += 'ORDER BY Name ASC LIMIT ' + QUERY_LIMIT;
            
            return Database.query(baseQuery);
            
        } catch (Exception e) {
            System.debug(LoggingLevel.ERROR, 'Error in searchAccounts: ' + e.getMessage() + ' | Stack Trace: ' + e.getStackTraceString());
            throw new AuraHandledException('Error searching accounts: ' + e.getMessage());
        }
    }
}
