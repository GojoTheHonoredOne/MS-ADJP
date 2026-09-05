import javax.swing.*;
import java.awt.*;

public class UIComponents extends JFrame {

    UIComponents() {

        setTitle("AWT and Swing Components");
        setSize(600, 450);
        setLayout(new FlowLayout());

        JLabel nameLabel =
            new JLabel("Name:");

        JTextField nameField =
            new JTextField(15);

        JButton submitButton =
            new JButton("Submit");

        JCheckBox javaBox =
            new JCheckBox("Java");

        JCheckBox pythonBox =
            new JCheckBox("Python");

        String[] courses = {
            "Java",
            "Python",
            "C",
            "C++",
            "HTML"
        };

        JList<String> courseList =
            new JList<>(courses);

        JScrollBar scrollBar =
            new JScrollBar(
                JScrollBar.HORIZONTAL,
                30,
                20,
                0,
                100
            );

        JMenuBar menuBar =
            new JMenuBar();

        JMenu fileMenu =
            new JMenu("File");

        JMenuItem openItem =
            new JMenuItem("Open");

        JMenuItem exitItem =
            new JMenuItem("Exit");

        fileMenu.add(openItem);
        fileMenu.add(exitItem);

        menuBar.add(fileMenu);

        setJMenuBar(menuBar);

        add(nameLabel);
        add(nameField);
        add(submitButton);
        add(javaBox);
        add(pythonBox);

        add(new JLabel("Select Course:"));

        add(new JScrollPane(courseList));

        add(scrollBar);

        setDefaultCloseOperation(
            JFrame.EXIT_ON_CLOSE
        );

        setVisible(true);
    }

    public static void main(String[] args) {

        new UIComponents();
    }
}