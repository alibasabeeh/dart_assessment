void main() {
  // Task 1: Record Destructuring
  var location = (city: "Tarim", long: 48.9, lat: 16.0);
  var (city: name, long: lon, lat: la) = location;
  print("City: $name, Coordinates: ($lon, $la)");

  // Task 2: List Rest Pattern
  List<int> numbers = [1, 2, 3, 4, 5, 10];
  var [first, ..., last] = numbers;
  print("First: $first, Last: $last");

  // Task 3: Switch with Map Patterns
  Map<String, String> response = {'status': 'success', 'data': 'User Logged In'};
  switch (response) {
    case {'status': 'success', 'data': var d}:
      print("Success Data: $d");
    case {'status': 'failure'}:
      print("Error: Operation failed");
  }

  // Pattern Applications Task 1
  Object obj = [0, 5];
  if (obj case [0, var second] && [_, _]) {
    print("Found a list of two items starting with 0. Second item: $second");
  }
}