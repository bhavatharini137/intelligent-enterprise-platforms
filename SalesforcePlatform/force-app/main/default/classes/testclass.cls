public class testclass{
    public static String tmethod(integer amt){
        if (amt >= 50000){
            return 'Gold';
        }
        else if (amt >= 20000){
            return 'Silver';
        }
        else{
            return 'Bronze';
        }
    }
}