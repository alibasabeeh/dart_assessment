// Assignment 11 & 12
class Employee {
  void work() => print("Employee is working");
}

class Manager extends Employee {
  @override
  void work() => print("Manager is managing the team");
}

mixin EmailNotification {
  void sendEmail(String msg) => print("Email Sent: $msg");
}

// Assignment 12: Encapsulation
class BankAccount with EmailNotification {
  double _balance = 0; // Private

  double get balance => _balance;
  set balance(double value) {
    if (value >= 0) _balance = value;
  }
}

void main() {
  // Assignment 10: Null Safety
  String? nullableName = null;
  // String nonNullable = null; // Error

  List<int>? list1 = null;
  List<int> list2 = [1, 2, ...?list1]; // Null-aware spread

  String username = nullableName ?? "Guest";
  print("User: ${nullableName?.length ?? 0}");

  // Assignment 15: Error Handling
  try {
    divideNumbers(10, 0);
  } catch (e) {
    print(e);
  } finally {
    print("Operation attempted");
  }
}

void divideNumbers(double a, double b) {
  if (b == 0) throw Exception("Cannot divide by zero");
  print("Result: ${a / b}");
}