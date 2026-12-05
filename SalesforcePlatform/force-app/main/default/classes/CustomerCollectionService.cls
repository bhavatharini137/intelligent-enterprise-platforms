
public with sharing class CustomerCollectionService {

    public static void processCustomers(
        List<Customer__c> customers
    ) {

        Set<String> uniqueEmails = new Set<String>();

        Map<String, List<Customer__c>> customersByStatus =
            new Map<String, List<Customer__c>>();

        for (Customer__c customer : customers) {

            // Remove duplicate emails
            if (!String.isBlank(customer.Customer_Email__c)) {
                uniqueEmails.add(
                    customer.Customer_Email__c.trim().toLowerCase()
                );
            }

            // Group customers by status
            String status = customer.Status__c;

            if (!customersByStatus.containsKey(status)) {
                customersByStatus.put(
                    status,
                    new List<Customer__c>()
                );
            }

            customersByStatus.get(status).add(customer);
        }

        System.debug('Total input customers: ' + customers.size());
        System.debug('Unique emails: ' + uniqueEmails.size());

        for (String status : customersByStatus.keySet()) {
            System.debug(
                'Status: ' + status +
                ' | Customer count: ' +
                customersByStatus.get(status).size()
            );
        }
    }
}
