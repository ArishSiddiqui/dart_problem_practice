void main() {
  // Q1. Find the sum of digits of a number.
  // print(sumOfDigits(1214));
  // Q2. Find the product of digits of a number.
  // print(productOfDigits(1215));
  // Q3. Count the number of digits in a given number.
  // print(digitCounts(-1112));
  // Q4. Check whether a number is even or odd.
  // isEvenOrOdd(121);
  // Q5. Check whether a number is a perfect number.
  // checkPerfectNumber(6);
  // Q6. Convert a decimal number to binary.
  print(decimalToBinary(0));
}

int sumOfDigits(int number) {
  int tNumber = number;
  int sum = 0;
  while (tNumber > 0) {
    int digit = tNumber % 10;
    sum += digit;
    tNumber ~/= 10;
  }
  return sum;
}

int productOfDigits(int number) {
  int tNumber = number;
  int product = 1;
  while (tNumber > 0) {
    int digit = tNumber % 10;
    product *= digit;
    tNumber ~/= 10;
  }
  return product;
}

int digitCounts(int number) {
  int tNumber = number < 0 ? -number : number;
  return tNumber.toString().length;
}

void isEvenOrOdd(int number) {
  if (number % 2 == 0) {
    print("Given number $number is an even number");
  } else {
    print("Given number $number is an odd number");
  }
}

void checkPerfectNumber(int number) {
  if (number <= 0) {
    print("Given number $number is not a perfect number");
    return;
  }
  int divisorsSum = 0;
  for (int i = 1; i < number; i++) {
    if (number % i == 0) {
      divisorsSum += i;
    }
  }
  if (divisorsSum == number) {
    print("Given number $number is a perfect number");
  } else {
    print("Given number $number is not a perfect number");
  }
}

String decimalToBinary(int number) {
  if (number == 0) return "0";
  String binary = "";
  int tNumber = number;
  while (tNumber > 0) {
    int remainder = tNumber % 2;
    binary = "$remainder" + binary;
    tNumber ~/= 2;
  }
  return binary;
}

//! Approach by ChatGPT

int digitCounts2(int number) {
  number = number.abs(); // handle negative numbers
  if (number == 0) return 1;

  int count = 0;
  while (number > 0) {
    count++;
    number ~/= 10;
  }
  return count;
}

void checkPerfectNumber2(int number) {
  if (number <= 1) {
    print("Given number $number is not a perfect number");
    return;
  }

  int sum = 1;

  for (int i = 2; i * i <= number; i++) {
    if (number % i == 0) {
      sum += i;
      if (i != number ~/ i) {
        sum += number ~/ i;
      }
    }
  }

  if (sum == number) {
    print("Given number $number is a perfect number");
  } else {
    print("Given number $number is not a perfect number");
  }
}
