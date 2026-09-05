import java.util.Scanner;

public class NumberCheck {

    static boolean isPalindrome(int n) {

        int original = n;
        int reverse = 0;

        while (n > 0) {

            int digit = n % 10;

            reverse = reverse * 10 + digit;

            n /= 10;
        }

        return original == reverse;
    }

    static boolean isArmstrong(int n) {

        int original = n;
        int sum = 0;

        int digits = String.valueOf(n).length();

        while (n > 0) {

            int digit = n % 10;

            sum += (int) Math.pow(digit, digits);

            n /= 10;
        }

        return original == sum;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a number: ");
        int n = sc.nextInt();

        System.out.println("Palindrome: " +
                isPalindrome(n));

        System.out.println("Armstrong: " +
                isArmstrong(n));

        sc.close();
    }
}