
class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (int i = 0; i < numCourses; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  double getAverageGrades() {
    if (numCourses == 0) {
      return 0.0;
    }

    int total = 0;

    for (int grade in grades) {
      total += grade;
    }

    return total / numCourses;
  }

  @override
  String toString() {
    return 'Student: ${super.toString()}';
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }

    courses.add(course);
    numCourses++;

    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }

    courses.remove(course);
    numCourses--;

    return true;
  }

  @override
  String toString() {
    return 'Teacher: ${super.toString()}';
  }
}

void main() {

  Person person = Person('Ahmed', 'Cairo');

  print(person);
  print('--------------------');

  Student student = Student('Mohamed', 'Giza');

  student.addCourseGrade('Dart', 90);
  student.addCourseGrade('Flutter', 85);
  student.addCourseGrade('OOP', 95);

  print(student);
  print('Number of Courses: ${student.numCourses}');

  student.printGrades();

  print('Average Grades: ${student.getAverageGrades()}');

  print('--------------------');

  Teacher teacher = Teacher('Ali', 'Alexandria');

  print(teacher);

  print('Add Dart: ${teacher.addCourse('Dart')}');
  print('Add Flutter: ${teacher.addCourse('Flutter')}');
  print('Add Dart Again: ${teacher.addCourse('Dart')}');
  print('Remove Dart: ${teacher.removeCourse('Dart')}');
  print('Remove Java: ${teacher.removeCourse('Java')}');
  print('Number of Courses: ${teacher.numCourses}');
  print('Courses: ${teacher.courses}');
}
