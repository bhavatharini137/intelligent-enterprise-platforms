public with sharing class OrderService {

    public static Decimal calculateOrderTotal(List<Order_Line__c> orderLines) {

    Decimal total = 0;

    for (Order_Line__c line : orderLines) {
        total += line.Line_Total__c;
    }

    return total;
}
    public static Decimal applyDiscount(Decimal total, Decimal discountPercentage) {

    Decimal discount = total * discountPercentage / 100;

    return total - discount;
}
    private static void validateOrderAmount(Decimal amount) {

    if (amount == null || amount <= 0) {
        throw new IllegalArgumentException(
            'Order amount must be greater than zero.'
        );
    }
}
    public static Decimal calculateDiscountedAmount(
    Decimal total,
    Decimal discountPercentage
) {
    validateOrderAmount(total);

    if (discountPercentage == null ||
        discountPercentage < 0 ||
        discountPercentage > 100) {

        throw new IllegalArgumentException(
            'Discount must be between 0 and 100.'
        );
    }

    return applyDiscount(total, discountPercentage);
}
}