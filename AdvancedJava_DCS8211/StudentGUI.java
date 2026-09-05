import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class StudentGUI extends JFrame
        implements ActionListener {

    JTextField nameField;
    JTextField markField;

    JButton button;

    JLabel result;

    StudentGUI() {

        setTitle(
                "Student Grade Calculator");

        setSize(400, 300);

        setLayout(
                new FlowLayout());

        add(new JLabel(
                "Student Name:"));

        nameField =
                new JTextField(20);

        add(nameField);

        add(new JLabel("Mark:"));

        markField =
                new JTextField(10);

        add(markField);

        button =
                new JButton(
                        "Calculate Grade");

        add(button);

        result =
                new JLabel();

        add(result);

        button.addActionListener(this);

        setDefaultCloseOperation(
                JFrame.EXIT_ON_CLOSE);

        setVisible(true);
    }

    public void actionPerformed(
            ActionEvent e) {

        String name =
                nameField.getText();

        int mark;

        try {

            mark =
                    Integer.parseInt(
                            markField.getText());
        }

        catch (NumberFormatException ex) {

            result.setText(
                    "Enter a valid mark");

            return;
        }

        String grade;

        if (mark >= 90)
            grade = "A";
        else if (mark >= 80)
            grade = "B";
        else if (mark >= 70)
            grade = "C";
        else if (mark >= 60)
            grade = "D";
        else
            grade = "F";

        result.setText(
                name + " - Grade: " + grade);
    }

    public static void main(String[] args) {

        new StudentGUI();
    }
}