import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

// Import fields for the Account object (assuming we're displaying balance sheet for an account)
import ACCOUNT_ID_FIELD from '@salesforce/schema/Account.Id';
import ACCOUNT_NAME_FIELD from '@salesforce/schema/Account.Name';

export default class Rexdev_balanceSheet extends LightningElement {
    @api recordId;
    @api showIcon;
    
    // Financial data properties
    assets = 1234.00;
    liabilities = 1234.00;
    lastUpdated = new Date();
    
    // Wire the record data
    @wire(getRecord, { recordId: '$recordId', fields: [ACCOUNT_ID_FIELD, ACCOUNT_NAME_FIELD] })
    account;
    
    // Helper method to format currency
    formatCurrency(amount) {
        return new Intl.NumberFormat('en-US', {
            style: 'currency',
            currency: 'USD',
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        }).format(amount);
    }
    
    // Computed properties for formatted display
    get formattedDate() {
        return this.lastUpdated.toLocaleDateString('en-US', {
            month: '2-digit',
            day: '2-digit',
            year: 'numeric'
        });
    }
    
    get formattedAssets() {
        return this.formatCurrency(this.assets);
    }
    
    get formattedLiabilities() {
        return this.formatCurrency(this.liabilities);
    }
    
    get formattedNetWorth() {
        const netWorth = this.assets - this.liabilities;
        return this.formatCurrency(netWorth);
    }
    
    get accountName() {
        return getFieldValue(this.account.data, ACCOUNT_NAME_FIELD) || 'Account';
    }
    
    // Method to update financial data (can be called from parent component)
    @api
    updateFinancialData(newAssets, newLiabilities) {
        this.assets = newAssets || 0;
        this.liabilities = newLiabilities || 0;
        this.lastUpdated = new Date();
    }
    
    // Method to refresh the component
    @api
    refresh() {
        this.lastUpdated = new Date();
    }
}