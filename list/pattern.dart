void main() {
  // Q1. Print a right-angled triangle star pattern.
  // rightAngledTriangle(5);
  // rightAngledTriangle2(5);
  // Q2. Print a number pattern (1, 12, 123, …).
  // numberPattern(5);
  // Q3. Print a multiplication table of a given number.
  // multiplicationTable(5);
  // Q4. Print all numbers divisible by 3 and 5 between 1 and 100.
  // divisibleBy3And5();
  // Q5. Print a pyramid star pattern.
  // pyramidPattern(5);
  actualPyramidPattern(5);
}

void rightAngledTriangle(int n) {
  for (int i = 1; i <= n; i++) {
    String stars = "";
    for (int j = 1; j <= i; j++) {
      stars += "*";
    }
    print(stars);
  }
}

void rightAngledTriangle2(int n) {
  for (int i = 1; i <= n; i++) {
    String stars = "";
    for (int j = n; j > 0; j--) {
      if (i >= j) {
        stars += "*";
      } else {
        stars += " ";
      }
    }
    print(stars);
  }
}

void pyramidPattern(int n) {
  for (int i = 1; i <= n; i++) {
    String stars = "";
    for (int j = n; j > 0; j--) {
      if (i >= j) {
        stars += "*";
      } else {
        stars += " ";
      }
    }
    for (int k = 2; k <= i; k++) {
      stars += "*";
    }
    print(stars);
  }
}

void actualPyramidPattern(int n) {
  for (int i = 1; i <= n; i++) {
    String stars = "";
    for (int j = n; j > 0; j--) {
      if (i == j) {
        stars += "/";
      } else {
        stars += i == n ? "_" : " ";
      }
    }
    for (int k = 1; k <= i; k++) {
      if (i == k) {
        stars += "\\";
      } else {
        stars += i == n ? "_" : " ";
      }
    }
    print(stars);
  }
}

void numberPattern(int n) {
  for (int i = 1; i <= n; i++) {
    String stars = "";
    for (int j = 1; j <= i; j++) {
      stars += "$j";
    }
    print(stars);
  }
}

void multiplicationTable(int n) {
  for (int i = 1; i <= 10; i++) {
    print("$n x $i = ${n * i}");
  }
}

void divisibleBy3And5() {
  for (int i = 1; i <= 100; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print(i);
    }
  }
}
