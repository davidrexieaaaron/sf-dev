import { LightningElement } from 'lwc';
import getTopAccounts from '@salesforce/apex/rexdev_AccountController.getTopAccounts';
import getTotalAccountCount from '@salesforce/apex/rexdev_AccountController.getTotalAccountCount';
import searchAccounts from '@salesforce/apex/rexdev_AccountController.searchAccounts';
import getSearchResultCount from '@salesforce/apex/rexdev_AccountController.getSearchResultCount';

export default class Rexdev_accountTable extends LightningElement {
    columns = [
        { 
            label: '#', 
            fieldName: 'rowNumber',
            type: 'number',
            fixedWidth: 80,
            hideDefaultActions: true,
            cellAttributes: { alignment: 'left' }
        },
        { label: 'Id', fieldName: 'Id', type: 'text' },
        { label: 'Name', fieldName: 'Name', type: 'text' },
        { label: 'Account Number', fieldName: 'AccountNumber', type: 'text' }
    ];

    accounts = [];
    error;
    searchTerm = '';
    debounceTimeout;
    isLoading = false;
    
    // Pagination properties
    currentPage = 1;
    pageSize = 5;
    totalRecords = 0;
    totalPages = 0;

    get hasPreviousPage() {
        return this.currentPage > 1;
    }

    get hasNextPage() {
        return this.currentPage < this.totalPages;
    }

    get isFirstPageDisabled() {
        return this.currentPage <= 1;
    }

    get isPreviousPageDisabled() {
        return this.currentPage <= 1;
    }

    get isNextPageDisabled() {
        return this.currentPage >= this.totalPages;
    }

    get isLastPageDisabled() {
        return this.currentPage >= this.totalPages;
    }

    get pageInfo() {
        const start = ((this.currentPage - 1) * this.pageSize) + 1;
        const end = Math.min(this.currentPage * this.pageSize, this.totalRecords);
        return `Showing ${start} to ${end} of ${this.totalRecords} records`;
    }

    get offset() {
        return (this.currentPage - 1) * this.pageSize;
    }

    connectedCallback() {
        this.loadData();
    }

    handleInput(event) {
        this.searchTerm = event.target.value;
        this.currentPage = 1; // Reset to first page on new search
        clearTimeout(this.debounceTimeout);
        this.debounceTimeout = setTimeout(() => this.loadData(), 300);
    }

    async loadData() {
        const term = this.searchTerm?.trim();
        this.isLoading = true;

        try {
            // Get accounts and count in parallel
            const [accounts, totalCount] = await Promise.all([
                term 
                    ? searchAccounts({ searchTerm: term, offset: this.offset, pageSize: this.pageSize })
                    : getTopAccounts({ offset: this.offset, pageSize: this.pageSize }),
                term
                    ? getSearchResultCount({ searchTerm: term })
                    : getTotalAccountCount()
            ]);

            // Add row numbers to accounts
            this.accounts = accounts.map((account, index) => ({
                ...account,
                rowNumber: this.offset + index + 1
            }));
            this.totalRecords = totalCount;
            this.totalPages = Math.ceil(this.totalRecords / this.pageSize);
            this.error = undefined;
        } catch (err) {
            this.error = err;
            this.accounts = [];
            this.totalRecords = 0;
            this.totalPages = 0;
        } finally {
            this.isLoading = false;
        }
    }

    handlePreviousPage() {
        if (this.hasPreviousPage) {
            this.currentPage--;
            this.loadData();
        }
    }

    handleNextPage() {
        if (this.hasNextPage) {
            this.currentPage++;
            this.loadData();
        }
    }

    handleFirstPage() {
        this.currentPage = 1;
        this.loadData();
    }

    handleLastPage() {
        this.currentPage = this.totalPages;
        this.loadData();
    }
}