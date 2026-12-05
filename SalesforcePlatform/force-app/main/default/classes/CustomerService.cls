public with sharing class CustomerService {
    
    private static void validateCustomer(String customerName, String email) {

    if (String.isBlank(customerName)) {
        throw new IllegalArgumentException('Customer name is required.');
    }

    if (String.isBlank(email)) {
        throw new IllegalArgumentException('Customer email is required.');
    }
}
    public static void createCustomer(String customerName, String email) {

    validateCustomer(customerName, email);

    Customer__c customer = new Customer__c(
        Name = customerName,
        Customer_Email__c = email,
        Status__c = 'Lead'
    );

    insert customer;

    System.debug('Customer created: ' + customer.Id);
}

}