import java.util.Scanner;

public class MatrixOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[][] a = new int[2][2];
        int[][] b = new int[2][2];

        int[][] sum = new int[2][2];
        int[][] product = new int[2][2];

        System.out.println("Enter Matrix A:");

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                a[i][j] = sc.nextInt();
            }
        }

        System.out.println("Enter Matrix B:");

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                b[i][j] = sc.nextInt();
            }
        }

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                sum[i][j] =
                        a[i][j] + b[i][j];

                for (int k = 0; k < 2; k++) {

                    product[i][j] +=
                            a[i][k] * b[k][j];
                }
            }
        }

        System.out.println("Matrix Addition:");

        for (int[] row : sum) {

            for (int x : row) {
                System.out.print(x + " ");
            }

            System.out.println();
        }

        System.out.println("Matrix Multiplication:");

        for (int[] row : product) {

            for (int x : row) {
                System.out.print(x + " ");
            }

            System.out.println();
        }

        sc.close();
    }
}