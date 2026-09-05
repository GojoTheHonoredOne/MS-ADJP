import java.rmi.*;

public class CalculatorClient {

    public static void main(String[] args) {

        try {

            Calculator obj =
                (Calculator) Naming.lookup(
                    "rmi://localhost/Calculator"
                );

            int result =
                obj.add(20, 30);

            System.out.println(
                "Addition = " + result
            );

        } catch (Exception e) {

            System.out.println(e);
        }
    }
}