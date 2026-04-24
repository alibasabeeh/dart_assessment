// Assignment 6: Typedef
typedef MapHandler = void Function(Map<String, dynamic> data);

// Assignment 6: Generics
class Box<T> {
  T content;
  Box(this.content);
}

void main() {
  // Assignment 4: Built-in Types
  double temperature = 36.5;
  int passengers = 50;
  String address = "Tarim, Hadramout";
  bool isDarkMode = true;

  // Assignment 5: List Operations
  List<String> employees = ["Ali", "Ahmed"];
  employees.addAll(["Hassan", "Mohammed"]); // Add to end
  employees.removeAt(1); // Remove by index
  employees.sort(); // Sort alphabetically
  print("Employees: $employees");

  // Assignment 5: Map & Records
  Map<String, int> grades = {"Math": 95, "Dart": 100, "Networking": 90};
  List<String> subjects = grades.keys.toList();
  print("Subjects: $subjects");

  // Records Function Call
  var result = getErrorDetails();
  print("Status: ${result.status}, Error: ${result.message}");

  // Assignment 6: Using Generics
  Box<int> intBox = Box(10);
  Box<String> strBox = Box("Flutter");
}

// Assignment 5 Task 3: Records
({bool status, String message, int code}) getErrorDetails() {
  return (status: false, message: "Connection Failed", code: 404);
}