public with sharing class CustomerSharingDemo {
    public static List<Customer__c> getvisibleCustomers(){
        
        List<Customer__c> customers=[
            SELECT Id, Name, Status__c
            FROM Customer__c
        ];
        return customers;
    }
}