import 'dart:async';

// Assignment 16: Extension Methods
extension ListUtils on List<int> {
  int sumAll() => fold(0, (prev, element) => prev + element);
  String toDescription() => "This list has ${this.length} elements";
}

// Assignment 17: Sealed Classes
sealed class Shape {}
class Circle extends Shape {}
class Square extends Shape {}

// Assignment 18: Async/Await
Future<void> fetchUserData() async {
  print("Fetching...");
  await Future.delayed(Duration(seconds: 3));
  print("Data retrieved!");
}

void main() async {
  List<int> myNums = [1, 2, 3];
  print("Sum: ${myNums.sumAll()}");
  
  await fetchUserData();
}