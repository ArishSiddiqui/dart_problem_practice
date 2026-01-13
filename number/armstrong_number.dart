import 'dart:math';

void main() {
  // Q1. Check whether a number is an Armstrong number.
  isArmstrongNumber(407);
}

void isArmstrongNumber(int number) {
  if (number < 0) {
    print("$number is not an Armstrong number");
    return;
  }
  String numberStr = number.toString();
  final int power = numberStr.length;
  int sum = 0;
  for (int i = 0; i < numberStr.length; i++) {
    int n = int.parse(numberStr[i]);
    int res = pow(n, power).toInt();
    sum += res;
  }
  if (sum == number) {
    print("$number is an Armstrong number");
  } else {
    print("$number is not an Armstrong number");
  }
}
