import java.util.Scanner;

public class StringOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a string: ");

        String str = sc.nextLine();

        System.out.println("Length = " +
                str.length());

        System.out.println("Uppercase = " +
                str.toUpperCase());

        System.out.println("Lowercase = " +
                str.toLowerCase());

        if (str.length() > 0) {

            System.out.println(
                    "First character = " +
                    str.charAt(0));
        }

        System.out.println(
                "Reversed string = " +
                new StringBuilder(str).reverse());

        sc.close();
    }
}