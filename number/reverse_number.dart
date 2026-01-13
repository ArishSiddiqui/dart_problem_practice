void main() {
  // Q1. Reverse a given number.
  // print(reversedNumber(15702));
  // Q2. Check whether a number is a palindrome.
  print(isNumberPalindrome(121));
}

bool isNumberPalindrome(int number) {
  int rNumber = reversedNumber(number);
  return rNumber == number;
}

int reversedNumber(int number) {
  int original = number;
  int reversed = 0;
  while (original > 0) {
    int last = original % 10;
    original ~/= 10;
    reversed = (reversed * 10) + last;
  }
  return reversed;
}
