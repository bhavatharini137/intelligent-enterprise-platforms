public abstract class Notification {
    
    public abstract void send();
    
    public void logNotification(){
        System.debug('Notification is processing');
    }

}