abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString();
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle(int length, int width, String color)
      : length = length,
        width = width,
        super(color);

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return 'Rectangle: length = $length, width = $width, color = $color';
  }
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(int base, int height, String color)
      : base = base,
        height = height,
        super(color);

  @override
  double getArea() {
    return (base * height) / 2;
  }

  @override
  String toString() {
    return 'Triangle: base = $base, height = $height, color = $color';
  }
}

void main() {

  Rectangle rectangle = Rectangle(10, 5, 'Blue');

  print(rectangle);
  print('Area: ${rectangle.getArea()}');

  print('----------------------');

  Triangle triangle = Triangle(8, 6, 'Red');

  print(triangle);
  print('Area: ${triangle.getArea()}');

  List<Shape> shapes = [
    Rectangle(10, 5, 'Blue'),
    Triangle(8, 6, 'Red'),
    Rectangle(4, 4, 'Green'),
  ];
  for (Shape shape in shapes) {
    print(shape);
    print('Area: ${shape.getArea()}');
    print('----------------------');
  }
}
