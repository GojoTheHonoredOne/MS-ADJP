import java.awt.*;

public class SimpleApplet {
    public static void main(String[] args) {
        Frame frame = new Frame("Simple Applet");

        Label title = new Label("Welcome to Java Applet");
        Button button = new Button("Click Me");

        frame.setLayout(new FlowLayout());
        frame.add(title);
        frame.add(button);

        frame.setBackground(Color.LIGHT_GRAY);

        frame.setSize(400, 200);
        frame.setVisible(true);

        frame.addWindowListener(new java.awt.event.WindowAdapter() {
            public void windowClosing(java.awt.event.WindowEvent e) {
                System.exit(0);
            }
        });
    }
}