void main() {
  // Q1. Rotate a list by k positions.
  print(rotateList2([1, 2, 4, 6, 8, 9], 8));
}

List rotateList(List list, int k) {
  while (k > 0) {
    var lastItem = list.removeLast();
    list.insert(0, lastItem);
    k--;
  }
  return list;
}

//! Approach by ChatGPT

List rotateList2(List list, int k) {
  int n = list.length;
  k = k % n;
  return [...list.sublist(n - k), ...list.sublist(0, n - k)];
}
