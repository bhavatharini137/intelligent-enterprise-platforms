public with sharing class OrderCollectionService {

    public static Map<Id, Decimal> calculateTotalsByCustomer(
        List<Order__c> orders
    ) {
        Map<Id, Decimal> totalsByCustomer =
            new Map<Id, Decimal>();

        for (Order__c orderRecord : orders) {

            if (orderRecord.Customer__c == null) {
                continue;
            }

            Decimal amount = orderRecord.Amount__c == null
                ? 0
                : orderRecord.Amount__c;

            Id customerId = orderRecord.Customer__c;

            if (!totalsByCustomer.containsKey(customerId)) {
                totalsByCustomer.put(customerId, 0);
            }

            totalsByCustomer.put(
                customerId,
                totalsByCustomer.get(customerId) + amount
            );
        }

        return totalsByCustomer;
    }
}