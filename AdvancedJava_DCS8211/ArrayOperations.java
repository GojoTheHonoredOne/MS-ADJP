import java.util.Arrays;
import java.util.Scanner;

public class ArrayOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of elements: ");
        int n = sc.nextInt();

        if (n <= 0) {
            System.out.println("Number of elements must be greater than zero.");
            sc.close();
            return;
        }

        int[] a = new int[n];

        for (int i = 0; i < n; i++) {

            System.out.print("Enter element " +
                    (i + 1) + ": ");

            a[i] = sc.nextInt();
        }

        int sum = 0;

        int largest = a[0];
        int smallest = a[0];

        for (int x : a) {

            sum += x;

            if (x > largest)
                largest = x;

            if (x < smallest)
                smallest = x;
        }

        System.out.println("Array: " +
                Arrays.toString(a));

        System.out.println("Sum = " + sum);

        System.out.println("Average = " +
                (sum / (double) n));

        System.out.println("Largest = " +
                largest);

        System.out.println("Smallest = " +
                smallest);

        Arrays.sort(a);

        System.out.println("Sorted Array = " +
                Arrays.toString(a));

        sc.close();
    }
}