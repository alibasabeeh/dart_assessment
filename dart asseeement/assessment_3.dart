import 'dart:math' as math_lib; // Import with alias
import 'dart:developer' show log; // Selective import

/// Calculates the Euclidean distance between two 2D points.
/// 
/// Parameters:
/// [x1], [y1]: Coordinates of the first point.
/// [x2], [y2]: Coordinates of the second point.
/// 
/// Returns: The distance as a double.
/// Formula: sqrt((x2-x1)^2 + (y2-y1)^2)
double calculateEuclideanDistance({
  required double x1,
  required double y1,
  required double x2,
  required double y2,
}) {
  return math_lib.sqrt(math_lib.pow(x2 - x1, 2) + math_lib.pow(y2 - y1, 2));
}

@Deprecated('Use calculateEuclideanDistance instead for better naming')
double calculateDistanceOld(double x1, double y1, double x2, double y2) {
  return calculateEuclideanDistance(x1: x1, y1: y1, x2: x2, y2: y2);
}

void main() {
  // Triggering deprecated warning
  double oldDist = calculateDistanceOld(0, 0, 3, 4);
  print("Old Function Result: $oldDist");

  double dist = calculateEuclideanDistance(x1: 0, y1: 0, x2: 3, y2: 4);
  print("New Function Distance: $dist");

  // Using selectively imported function
  log("Calculation completed successfully.");
}