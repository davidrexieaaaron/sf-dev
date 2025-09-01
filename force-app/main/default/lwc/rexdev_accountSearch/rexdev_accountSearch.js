import { LightningElement, wire, track } from 'lwc';
import searchAccounts from '@salesforce/apex/rexdev_AccountSearchController.searchAccounts';

const COLUMNS = [
    { label: 'Account Name', fieldName: 'Name', type: 'text' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Billing Street', fieldName: 'BillingStreet', type: 'text' },
    { label: 'Billing City', fieldName: 'BillingCity', type: 'text' },
    { label: 'Billing State', fieldName: 'BillingState', type: 'text' },
    { label: 'Billing Country', fieldName: 'BillingCountry', type: 'text' },
    { label: 'Website', fieldName: 'Website', type: 'url' }
];

export default class Rexdev_accountSearch extends LightningElement {
    columns = COLUMNS;
    @track searchTerm = '';
    @track accounts;
    error;

    // Wire the apex method with the searchTerm parameter
    @wire(searchAccounts, { searchKey: '$searchTerm' })
    wiredAccounts({ error, data }) {
        if (data) {
            this.accounts = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.accounts = undefined;
        }
    }

    // Handle input change
    handleSearchChange(event) {
        // Debouncing this method: do not update the reactive property as long as this function is being called within a delay of 300 ms
        window.clearTimeout(this.delayTimeout);
        const searchKey = event.target.value;
        
        this.delayTimeout = setTimeout(() => {
            this.searchTerm = searchKey;
        }, 300);
    }
}
