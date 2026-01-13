import 'dart:math';

void main() {
  // print(getLargest(-10, -20, -5));
  print(getLargest3(10, 20, 5));
}

int getLargest(int a, b, c) {
  int l = a;
  if (b > l) {
    l = b;
  }
  if (c > l) {
    l = c;
  }
  return l;
}

//! Approach by ChatGPT

int getLargest1(int a, int b, int c) {
  return max(a, max(b, c));
}

int getLargest2(int a, int b, int c) {
  return [a, b, c].reduce((x, y) => x > y ? x : y);
}

int getLargest3(int a, int b, int c) {
  return (a > b) ? (a > c ? a : c) : (b > c ? b : c);
}
