
import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject()
      : color = 'white',
        filled = false;

  GeometricObject.withDetails({
    required this.color,
    required this.filled,
  });

  @override
  String toString() {
    return 'Color: $color, Filled: $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle()
      : side1 = 1.0,
        side2 = 1.0,
        side3 = 1.0,
        super();

  Triangle.withSides({
    required this.side1,
    required this.side2,
    required this.side3,
    String color = 'white',
    bool filled = false,
  }) : super.withDetails(color: color, filled: filled);

  double getArea() {
    double s = getPerimeter() / 2;

    return sqrt(
      s * (s - side1) * (s - side2) * (s - side3),
    );
  }

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  // No Argument Constructor
  Rectangle()
      : height = 1.0,
        width = 1.0,
        super();

  Rectangle.withDimensions({
    required this.height,
    required this.width,
    required String color,
    required bool filled,
  }) : super.withDetails(color: color, filled: filled);

  double getArea() {
    return height * width;
  }

  double getPerimeter() {
    return 2 * (height + width);
  }

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

void main() {
  GeometricObject object = GeometricObject();

  print(object);
  print('--------------------');

  Triangle triangle1 = Triangle();

  print(triangle1);
  print('Area: ${triangle1.getArea()}');
  print('Perimeter: ${triangle1.getPerimeter()}');
  print('--------------------');

  Triangle triangle2 = Triangle.withSides(
    side1: 3.0,
    side2: 4.0,
    side3: 5.0,
    color: 'Blue',
    filled: true,
  );

  print(triangle2);
  print('Area: ${triangle2.getArea()}');
  print('Perimeter: ${triangle2.getPerimeter()}');
  print('--------------------');

  Rectangle rectangle1 = Rectangle();

  print(rectangle1);
  print('Area: ${rectangle1.getArea()}');
  print('Perimeter: ${rectangle1.getPerimeter()}');
  print('--------------------');

  Rectangle rectangle2 = Rectangle.withDimensions(
    height: 5.0,
    width: 10.0,
    color: 'Red',
    filled: true,
  );

  print(rectangle2);
  print('Area: ${rectangle2.getArea()}');
  print('Perimeter: ${rectangle2.getPerimeter()}');
}
