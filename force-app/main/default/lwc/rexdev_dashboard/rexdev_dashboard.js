import { LightningElement, api } from 'lwc';

export default class Rexdev_dashboard extends LightningElement {
    @api showIcons;
    @api incomeAmount = 12345;
    @api digitalActivityStatus = 'Enrolled in Online Banking';
    @api medicalCheckupEnabled;
    isLoading = false;

    connectedCallback() {
        this.isLoading = true;
        setTimeout(() => {
            this.isLoading = false;
        }, 2000);
    }
    
    // Computed properties for dynamic content
    get formattedIncome() {
        return new Intl.NumberFormat('en-US', {
            style: 'currency',
            currency: 'USD',
            minimumFractionDigits: 0,
            maximumFractionDigits: 0
        }).format(this.incomeAmount);
    }
    
    get incomeText() {
        return `Total income ${this.formattedIncome}`;
    }
    
    // Method to handle medical checkup button click
    handleMedicalCheckup() {
        // Dispatch custom event for parent component to handle
        const event = new CustomEvent('medicalcheckup', {
            detail: {
                action: 'launch',
                timestamp: new Date().toISOString()
            }
        });
        this.dispatchEvent(event);
        
        // You can also add navigation logic here if needed
        // this[NavigationMixin.Navigate]({
        //     type: 'standard__webPage',
        //     attributes: {
        //         url: '/medical-checkup'
        //     }
        // });
    }
    
    // Method to update income amount
    @api
    updateIncome(newAmount) {
        this.incomeAmount = newAmount || 0;
    }
    
    // Method to update digital activity status
    @api
    updateDigitalActivity(status) {
        this.digitalActivityStatus = status || 'Enrolled in Online Banking';
    }
    
    // Method to toggle medical checkup availability
    @api
    toggleMedicalCheckup(enabled) {
        this.medicalCheckupEnabled = enabled;
    }
    
    // Method to refresh the dashboard
    @api
    refresh() {
        // Trigger any refresh logic here
        this.dispatchEvent(new CustomEvent('refresh'));
    }
}