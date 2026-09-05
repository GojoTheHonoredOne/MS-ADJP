import java.util.Scanner;

public class FibonacciFactorial {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter n: ");
        int n = sc.nextInt();

        int a = 0;
        int b = 1;

        System.out.println("Fibonacci Series:");

        for (int i = 1; i <= n; i++) {

            System.out.print(a + " ");

            int c = a + b;

            a = b;
            b = c;
        }

        long factorial = 1;

        for (int i = 1; i <= n; i++) {
            factorial *= i;
        }

        System.out.println();
        System.out.println("Factorial = " + factorial);

        sc.close();
    }
}