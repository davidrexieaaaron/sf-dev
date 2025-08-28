public with sharing class rexdev_AccountController {
    /**
     * Retrieves Account records for display in a Lightning Web Component datatable with pagination.
     * Results are ordered by Name ascending for deterministic presentation.
     *
     * @param offset the number of records to skip for pagination
     * @param pageSize the maximum number of records to return
     * @return List<Account> - Account records with Id, Name, and AccountNumber fields.
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> getTopAccounts(Integer offset, Integer pageSize) {
        return [
            SELECT Id, Name, AccountNumber
            FROM Account
            ORDER BY Name ASC
            LIMIT :pageSize
            OFFSET :offset
        ];
    }

    /**
     * Gets the total count of Account records for pagination calculations.
     *
     * @return Integer - total count of Account records
     */
    @AuraEnabled(cacheable=true)
    public static Integer getTotalAccountCount() {
        return [SELECT COUNT() FROM Account];
    }

    /**
     * Searches Account records by Name containing the provided search term with pagination.
     * Returns records with Id, Name, and AccountNumber for LWC datatable.
     *
     * @param searchTerm the user input to match against Account Name (case-insensitive)
     * @param offset the number of records to skip for pagination
     * @param pageSize the maximum number of records to return
     * @return List<Account> list of accounts matching the filter
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccounts(String searchTerm, Integer offset, Integer pageSize) {
        String prepared = (searchTerm == null) ? '' : searchTerm.trim();
        if (prepared == null || prepared == '') {
            return new List<Account>();
        }

        String likePattern = '%' + String.escapeSingleQuotes(prepared) + '%';

        return [
            SELECT Id, Name, AccountNumber
            FROM Account
            WHERE Name LIKE :likePattern
            ORDER BY Name ASC
            LIMIT :pageSize
            OFFSET :offset
        ];
    }

    /**
     * Gets the total count of Account records matching the search term for pagination.
     *
     * @param searchTerm the user input to match against Account Name
     * @return Integer - total count of matching Account records
     */
    @AuraEnabled(cacheable=true)
    public static Integer getSearchResultCount(String searchTerm) {
        String prepared = (searchTerm == null) ? '' : searchTerm.trim();
        if (prepared == null || prepared == '') {
            return 0;
        }

        String likePattern = '%' + String.escapeSingleQuotes(prepared) + '%';

        return [SELECT COUNT() FROM Account WHERE Name LIKE :likePattern];
    }
}