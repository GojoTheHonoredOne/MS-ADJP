import java.io.*;

public class FileDemo {

    public static void main(String[] args) {

        try {

            FileWriter writer =
                    new FileWriter("student.txt");

            writer.write("Name: Arun\n");
            writer.write("Course: MCA\n");
            writer.write(
                    "Subject: Java Programming\n");

            writer.close();

            BufferedReader reader =
                    new BufferedReader(
                            new FileReader(
                                    "student.txt"));

            String line;

            while ((line =
                    reader.readLine()) != null) {

                System.out.println(line);
            }

            reader.close();
        }

        catch (IOException e) {

            System.out.println(
                    "File error: " +
                    e.getMessage());
        }
    }
}