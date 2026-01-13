void main() {
  // Q1. Check whether a given number is a prime number.
  // print(isPrimeNumber(109));
  // Q2. Find all prime numbers between 1 and 100.
  printAllPrimes(1, 109);
}

bool isPrimeNumber(int number) {
  if (number <= 1) return false;
  if (number <= 3) return true;
  if (number % 2 == 0) return false;
  for (int i = 3; i * i <= number; i += 2) {
    if (number % i == 0) return false;
  }
  return true;
}

//! Approach by ChatGPT

bool isPrimeNumber2(int number) {
  if (number <= 1) return false;
  if (number <= 3) return true;

  for (int i = 2; i * i <= number; i++) {
    if (number % i == 0) {
      return false;
    }
  }
  return true;
}

void printAllPrimes(int start, end) {
  for (int i = start; i <= end; i++) {
    if (isPrimeNumber(i)) print(i);
  }
}
