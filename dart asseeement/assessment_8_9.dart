enum OrderState { pending, shipped, delivered }

void main() {
  // Assignment 8: BMI & Named Parameters
  print("BMI: ${calculateBMI(weight: 75, height: 1.75)}");
  greetUser("Ali");
  registerUser(id: 101, username: "ali_basabeh");

  // Assignment 8: Arrow Function
  print("Is 10 positive? ${isPositive(10)}");

  // Assignment 9: Switch Expression
  OrderState state = OrderState.pending;
  String statusArabic = switch (state) {
    OrderState.pending => "قيد الانتظار",
    OrderState.shipped => "تم الشحن",
    OrderState.delivered => "تم التوصيل",
  };
  print("حالة الطلب: $statusArabic");

  // Assignment 9: Loops
  List<double> prices = [100, 200, 300];
  for (var p in prices) {
    print("Price after tax: ${p * 1.15}");
  }
}

// Assignment 8 Tasks
double calculateBMI({required double weight, required double height}) => weight / (height * height);

void greetUser(String name, [String? title]) => print("Hello ${title ?? ''} $name");

void registerUser({required int id, required String username}) => print("User $username registered.");

bool isPositive(int n) => n > 0;