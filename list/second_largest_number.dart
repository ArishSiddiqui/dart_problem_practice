void main() {
  // Q1. Find the second largest element in a list.
  print(getSecondLargest([5, 5, 5]));
}

int? getSecondLargest(List<int> list) {
  if (list.isEmpty || list.length == 1) {
    return null;
  }
  int? firstLargest;
  int? secondLargest;
  for (int i in list) {
    if (firstLargest == null || i > firstLargest) {
      secondLargest = firstLargest;
      firstLargest = i;
    } else if (secondLargest == null || i > secondLargest && i < firstLargest) {
      secondLargest = i;
    }
  }
  print("$firstLargest, $secondLargest");
  return secondLargest;
}
