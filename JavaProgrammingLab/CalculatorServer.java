import java.rmi.*;

public class CalculatorServer {

    public static void main(String[] args) {

        try {

            CalculatorImpl obj =
                new CalculatorImpl();

            Naming.rebind(
                "rmi://localhost/Calculator",
                obj
            );

            System.out.println(
                "Calculator Server Started"
            );

        } catch (Exception e) {

            System.out.println(e);
        }
    }
}