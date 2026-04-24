void main() {
  // Task 1: Shopping Cart
  double p1 = 40.0, p2 = 35.0, p3 = 30.0;
  double total = p1 + p2 + p3;
  if (total > 100) {
    total += total * 0.15; // إضافة ضريبة 15%
  } else {
    total += 5; // إضافة شحن ثابت
  }
  print("Total Cost: $total");

  // Task 2: Logical Expression
  int userAge = 20;
  bool hasSubscription = true;
  bool isAdmin = false;

  bool canAccess = (userAge > 18 && hasSubscription) || isAdmin;
  print("Access Granted: $canAccess");

  // Task 3: Even and Divisible by 7
  int number = 14;
  bool result = (number % 2 == 0) && (number % 7 == 0);
  print("Is $number even and divisible by 7? $result");

  // Task 4: Case-insensitive Comparison
  String str1 = "Flutter";
  String str2 = "FLUTTER";
  bool areEqual = str1.toLowerCase() == str2.toLowerCase();
  print("Strings are equal (case-insensitive): $areEqual");
}