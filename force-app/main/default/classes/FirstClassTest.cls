/**
 * @description  Test class for FirstClass utility methods.
 * @date         2024-06-11
 * @group        Utility Classes - Tests
 */
@IsTest
private class FirstClassTest {

    /**
     * @description  Verifies that sayHello executes without exceptions.
     */
    @IsTest
    static void testSayHello_doesNotThrow() {
        Test.startTest();
        FirstClass.sayHello();
        Test.stopTest();

        System.assert(true, 'sayHello should complete without throwing an exception.');
    }
}