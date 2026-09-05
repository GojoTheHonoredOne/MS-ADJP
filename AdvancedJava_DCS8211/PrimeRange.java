import java.util.Scanner;

public class PrimeRange {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter lower limit: ");
        int start = sc.nextInt();

        System.out.print("Enter upper limit: ");
        int end = sc.nextInt();

        System.out.println("Prime numbers:");

        for (int n = start; n <= end; n++) {

            if (n < 2)
                continue;

            boolean prime = true;

            for (int i = 2; i <= n / i; i++) {

                if (n % i == 0) {
                    prime = false;
                    break;
                }
            }

            if (prime)
                System.out.print(n + " ");
        }

        System.out.println();

        sc.close();
    }
}