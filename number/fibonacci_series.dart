void main() {
  getFibonacciNumber(10);
}

void getFibonacciNumber(int count) {
  int tCount = 0;
  int old = 0;
  int sum = 1;
  print(old);
  print(sum);
  while (tCount < count - 2) {
    int tSum = sum;
    sum = old + sum;
    old = tSum;
    tCount++;
    print(sum);
  }
}
