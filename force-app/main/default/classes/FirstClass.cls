/**
 * @description  FirstClass provides utility methods for demonstration purposes.
 * @author       Your Name
 * @date         2024-06-11
 * @group        Utility Classes
 * @modification_history
 *  - 2024-06-11  Your Name  Created class and sayHello method.
 */
public class FirstClass {

    /**
     * @description  Logs a hello message to the debug log.
     * @bestpractice Use logging for debugging only; remove or lower log level in production.
     */
    public static void sayHello() {
        System.debug(LoggingLevel.INFO, 'Hello Cursor');
        List<String> myList = new List<String>();
        myList.add('Hello');
        myList.add('World');
        myList.add('!');
        System.debug(myList);
    }
    
}