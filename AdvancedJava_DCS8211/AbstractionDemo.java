abstract class Shape {

    abstract void area();
}

interface Printable {

    void print();
}

class Circle extends Shape
        implements Printable {

    double radius = 5;

    public void area() {

        System.out.println(
                "Area = " +
                Math.PI * radius * radius);
    }

    public void print() {

        System.out.println(
                "Circle object");
    }
}

public class AbstractionDemo {

    public static void main(String[] args) {

        Circle c = new Circle();

        c.area();

        c.print();
    }
}