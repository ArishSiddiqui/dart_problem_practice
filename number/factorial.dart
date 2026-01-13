import 'dart:math';

void main() {
  // Q1. Find the factorial of a given number.
  // print(getFactorial(6));
  // print(getFactorialByRecursion(10));
  /* Q2. var list = [1,3,[4,[3,6],2],6,8];
     output will be [1,3,16,27,216,4,6,8]; */
  getOutput();
}

int getFactorial(int number) {
  int factorial = 1;
  for (int i = number; i > 0; i--) {
    factorial *= i;
  }
  return factorial;
}

int getFactorialByRecursion(int number) {
  if (number < 1) {
    return 1;
  }
  return number * getFactorialByRecursion(number - 1);
}

void getOutput() {
  var list = [
    1,
    3,
    [
      4,
      [3, 6],
      2,
    ],
    6,
    8,
  ];
  print(getNumbers(list, 1));
}

List<int> getNumbers(List<dynamic> data, int power) {
  List<int> res = [];
  for (int i = 0; i < data.length; i++) {
    if (data[i] is List) {
      List<int> x = getNumbers(data[i], power + 1);
      res.addAll(x);
    } else {
      int n = pow(data[i], power).toInt();
      res.add(n);
    }
  }
  return res;
}
