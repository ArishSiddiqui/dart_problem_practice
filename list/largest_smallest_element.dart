void main() {
  // Q1. Find the largest and smallest element in a list.
  largestSmallestElement([5, 4, 6, 1, 2, 9, 8]);
}

void largestSmallestElement(List<int> x) {
  if (x.isEmpty) {
    return;
  }
  int largest = x[0];
  int smallest = x[0];
  for (int n in x) {
    if (n > largest) {
      largest = n;
    } else if (n < smallest) {
      smallest = n;
    }
  }
  print("Largest number: $largest, Smallest number: $smallest");
}
