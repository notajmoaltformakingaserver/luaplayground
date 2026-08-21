// Java learning playground
// Compile and run: javac Example.java && java Example
import java.util.ArrayList;
import java.util.List;

public class Example {
    record User(String name, int age) {}

    static int add(int... numbers) {
        int total = 0;
        for (int number : numbers) total += number;
        return total;
    }

    public static void main(String[] args) {
        System.out.println("--- Variables and collections ---");
        User user = new User("Ada", 36);
        System.out.println(user.name() + " is " + user.age());

        List<String> fruits = new ArrayList<>(List.of("apple", "banana", "mango"));
        fruits.add("pear");
        fruits.forEach(System.out::println);
        System.out.println("sum: " + add(1, 2, 3, 4));

        try {
            int result = 10 / 0;
            System.out.println(result);
        } catch (ArithmeticException error) {
            System.out.println("handled: " + error.getMessage());
        }
    }
}

// Exercises: create an Account class, read a file, and use streams to filter data.
