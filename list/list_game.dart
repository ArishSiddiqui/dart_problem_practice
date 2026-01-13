void main() {
  // Q1. Find the sum of all elements in a list.
  print(getSum([1, 2, 4, 6, 8, 9]));
  // Q2. Merge two lists.
  print(mergeList([1, 2, 4], [0, 9, 5]));
  // Q3. Reverse a list without using built-in methods.
  print(reversedList([1, 2, 4, 6, 8, 9]));
  // Q4. Find all even and odd numbers in a list.
  getOddAndEven([1, 2, 4, 6, 8, 9]);
}

int getSum(List<int> list) {
  if (list.isEmpty) {
    return 0;
  }
  int sum = 0;
  for (int i in list) {
    sum += i;
  }
  return sum;
}

List mergeList(List list1, List list2) {
  if (list1.isEmpty && list2.isEmpty) {
    return [];
  }
  return [...list1, ...list2];
}

List reversedList(List list) {
  List reversedList = [];
  for (int i = list.length - 1; i >= 0; i--) {
    reversedList.add(list[i]);
  }
  return reversedList;
}

void getOddAndEven(List<int> list) {
  List<int> odds = [];
  List<int> evens = [];
  for (int i in list) {
    if (i % 2 == 0) {
      evens.add(i);
    } else {
      odds.add(i);
    }
  }
  print("Odds: $odds\nEvens: $evens");
}
