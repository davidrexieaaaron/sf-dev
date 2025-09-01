/**
 * Controller for searching Account records.
 * This class includes methods to retrieve default records and search for specific accounts.
 /**
  * @description Controller for searching accounts.
  */
 public with sharing class AccountSearchController {
     /**
      * @description Retrieves a default list of 10 non-deleted Account records
      * @return List<Account> List of Account records with Id, Name, and AccountNumber fields
      */
     @AuraEnabled(cacheable=true)
     public static List<Account> getDefaultRecords() {
         return [SELECT Id, Name, AccountNumber FROM Account WHERE IsDeleted = false  WITH USER_MODE LIMIT 10];
     }
     /**
      * @description Searches for accounts based on the provided search key.
      * @param searchKey The search key to look for in account names or account numbers.
      * @return A list of Account objects matching the search criteria.
      */
     @AuraEnabled(cacheable=true)
     public static List<Account> searchAccounts(String searchKey) {
         String query = '%' + String.escapeSingleQuotes(searchKey) + '%';
         return [SELECT Id, Name, AccountNumber FROM Account
                 WHERE IsDeleted = false
                 AND (Name LIKE :query OR AccountNumber LIKE :query) WITH USER_MODE];
     }
}
