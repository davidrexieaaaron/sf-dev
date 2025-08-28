/**
 * @description Handler class for Account trigger operations
 */
public class rexdev_AccountTriggerHandler {
    private static Boolean isExecuting = false;
    
    /**
     * @description Constructor to prevent multiple execution
     */
    public rexdev_AccountTriggerHandler() {
        if(isExecuting) {
            throw new TriggerHandlerException('Trigger handler is already executing');
        }
        isExecuting = true;
    }
    
    /**
     * @description Handle before insert operations
     * @param newAccounts List of new Account records
     */
    public void beforeInsert(List<Account> newAccounts) {
        // Add your before insert logic here
        system.debug('newAccounts: ' + newAccounts);
    }
    
    /**
     * @description Handle after insert operations
     * @param newAccounts List of new Account records
     */
    public void afterInsert(List<Account> newAccounts) {
        // Add your after insert logic here
    }
    
    /**
     * @description Handle before update operations
     * @param oldMap Map of old Account records
     * @param newMap Map of new Account records
     */
    public void beforeUpdate(Map<Id, Account> oldMap, Map<Id, Account> newMap) {
        // Add your before update logic here
    }
    
    /**
     * @description Handle after update operations
     * @param oldMap Map of old Account records
     * @param newMap Map of new Account records
     */
    public void afterUpdate(Map<Id, Account> oldMap, Map<Id, Account> newMap) {
        // Add your after update logic here
    }
    
    /**
     * @description Handle before delete operations
     * @param oldAccounts List of Accounts to be deleted
     */
    public void beforeDelete(List<Account> oldAccounts) {
        // Add your before delete logic here
    }
    
    /**
     * @description Handle after delete operations
     * @param oldAccounts List of deleted Account records
     */
    public void afterDelete(List<Account> oldAccounts) {
        // Add your after delete logic here
    }
    
    /**
     * @description Handle after undelete operations
     * @param newAccounts List of undeleted Account records
     */
    public void afterUndelete(List<Account> newAccounts) {
        // Add your after undelete logic here
    }
    
    /**
     * @description Custom exception class for trigger handler
     */
    public class TriggerHandlerException extends Exception {}
}