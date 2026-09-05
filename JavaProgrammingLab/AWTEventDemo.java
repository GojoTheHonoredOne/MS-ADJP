import java.awt.*;
import java.awt.event.*;

public class AWTEventDemo
        extends Frame
        implements ActionListener {

    TextField textField;
    Button helloButton;
    Button clearButton;

    AWTEventDemo() {

        setTitle("AWT Event Handling");
        setSize(400, 200);
        setLayout(new FlowLayout());

        textField =
            new TextField(20);

        helloButton =
            new Button("Hello");

        clearButton =
            new Button("Clear");

        helloButton.addActionListener(this);
        clearButton.addActionListener(this);

        add(textField);
        add(helloButton);
        add(clearButton);

        addWindowListener(
            new WindowAdapter() {

                public void windowClosing(
                    WindowEvent e) {

                    dispose();
                }
            }
        );

        setVisible(true);
    }

    public void actionPerformed(
        ActionEvent e) {

        if (e.getSource() == helloButton) {

            textField.setText(
                "Hello! Welcome to Java"
            );
        }

        if (e.getSource() == clearButton) {

            textField.setText("");
        }
    }

    public static void main(String[] args) {

        new AWTEventDemo();
    }
}