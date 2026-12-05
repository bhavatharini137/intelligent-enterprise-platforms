public class CustomerLoyaltyService {

    public static String calculateLoyaltyTier(Decimal totalSpend) {

        if (totalSpend >= 50000) {
            return 'Gold';
        } 
        else if (totalSpend >= 20000) {
            return 'Silver';
        } 
        else {
            return 'Bronze';
        }
    }
}