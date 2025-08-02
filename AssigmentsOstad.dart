abstract class Role { ///defined interface named role Task A
  void displayRole();
}

class StudentRoleType implements Role { ///role for student
  @override
  void displayRole() {
    print("Role Type: Student");
  }
}

class TeacherRoleType implements Role {///role for teacher
  @override
  void displayRole() {
    print("Role Type: Teacher");
  }
}

abstract class Person implements Role { ///class person B
  String name;
  int age;
  String address;
  Role assignedRole;

  Person(this.assignedRole, this.name, this.age, this.address);

  String get getName {
    return name;
  }

  int get getAge {
    return age;
  }

  String get getAddress {
    return address;
  }

  @override
  void displayRole() {
    assignedRole.displayRole();
  }

}
class Student extends Person { /// c Student extends person
  int studentID;
  String grade;
  List<double> courseScores;

  Student(
    super.roleForPerson,
    super.name,
    super.age,
    super.address,
    this.studentID,
    this.grade,
    this.courseScores,
  );


  double calculateAverageScore() {
    if (courseScores.isEmpty) return 0.0;
    double total = courseScores.reduce((a, b) => a + b);
    return total / courseScores.length;
  }

  @override
  void displayRole() {
    print("Role: Student");
  }
}

class Teacher extends Person { //c Student extends person
  int teacherID;
  List<String> coursesTaught;

  Teacher(
    super.roleForPerson,
    super.name,
    super.age,
    super.address,
    this.teacherID,
    this.coursesTaught,
  );


  @override
  void displayRole() {
    print("Role: Teacher");
  }

  void displayCoursesTaught() {
    print("Courses Taught  $name:"); //
    if (coursesTaught.isEmpty) {
      print("- (No courses assigned)");
    } else {
      for (String course in coursesTaught) {
        print("- $course");
      }
    }
  }
}
class StudentManagementSystem { ///E management system
  void run() {

    Role studentRoleObject = StudentRoleType();
    Role teacherRoleObject = TeacherRoleType();

    Student student = Student(
      studentRoleObject,
      "John Doe",
      20,
      "123 Main St",
      101,
      "A",
      [90.0, 85.0, 82.0],
    );


    Teacher teacher = Teacher(
      teacherRoleObject,
      "Alice Smith",
      35, // 3. age
      "456 College Rd",
      201, //
      ["Math", "English", "Bangla"],
    );

    print("Student Information :");
    student.displayRole();

    print("Name: ${student.getName}");
    print("Age: ${student.getAge}");
    print("Address: ${student.getAddress}");
    print(
      "Average Score: ${student.calculateAverageScore().toStringAsFixed(1)}\n",
    );

    print("Teacher Information :");
    teacher.displayRole();
    print("Name: ${teacher.getName}");
    print("Age: ${teacher.getAge}");
    print("Address: ${teacher.getAddress}");
    teacher.displayCoursesTaught();
  }
}

void main() {
  StudentManagementSystem management = StudentManagementSystem();
  management.run();
}
