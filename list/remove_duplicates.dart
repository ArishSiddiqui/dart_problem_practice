void main() {
  // Q1. Remove duplicate elements from a list.
  print(removeDuplicates3([1, 2, 5, 2, 2, 1, 6, 6, 5, 8]));
}

/*
Time Complexity

Outer loop → O(n)
Inner loop → O(n)
removeAt() → O(n) (because elements shift)

Worst case:
O(n³) (nested loops + shifting)

Space Complexity

No extra data structures used
O(1) (in-place modification)
*/
List<int> removeDuplicates(List<int> list) {
  for (int i = 0; i < list.length; i++) {
    int j = i + 1;
    while (j < list.length) {
      if (list[i] == list[j]) {
        list.removeAt(j);
      } else {
        j++;
      }
    }
  }
  return list;
}

// Best / Optimized Approach
/*
Time: O(n)
Space: O(n) (extra Set)
*/
List<int> removeDuplicates2(List<int> list) {
  return list.toSet().toList();
}

//! Approach by ChatGPT
/*
Time: O(n²) (contains is O(n))
Space: O(n)
*/
List<int> removeDuplicates3(List<int> list) {
  List<int> unique = [];
  for (int i = 0; i < list.length; i++) {
    if (!unique.contains(list[i])) {
      unique.add(list[i]);
    }
  }
  return unique;
}
