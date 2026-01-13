void main() {
  // Q1. Find the LCM and GCD of two numbers.
  getLcm(4, 6);
}

void getLcm2(int a, int b) {
  int largeNum = 0;
  int smallNum = 0;
  if (a > b) {
    largeNum = a;
    smallNum = b;
  } else {
    largeNum = b;
    smallNum = a;
  }
  print("$largeNum, $smallNum");
  for (int i = 1; i <= smallNum; i++) {
    int x = largeNum * i;
    if (x % smallNum == 0) {
      print("LCM for ($a, $b) is $x");
      break;
    }
  }
}

//! Approach by ChatGPT

void getLcm(int a, int b) {
  int gcd = _getGCD(a, b);
  print("GCD is $gcd");
  int lcm = (a * b) ~/ gcd;
  print("LCM is $lcm");
}

int _getGCD(int a, int b) {
  return b == 0 ? a : _getGCD(b, a % b);
}
