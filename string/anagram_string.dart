void main() {
  // Q1. Check whether two strings are anagrams.
  print(isAnagrams("pot", "otp"));
}

bool isAnagrams(String a, String b) {
  if (a.isEmpty || b.isEmpty) {
    return false;
  } else if (a.length != b.length) {
    return false;
  }
  Map<String, int> x = {};
  for (int i = 0; i < a.length; i++) {
    String aKey = a[i].toLowerCase();
    String bKey = b[i].toLowerCase();
    x[aKey] = (x[aKey] ?? 0) + 1;
    x[bKey] = (x[bKey] ?? 0) - 1;
  }
  int finalSum = 0;
  x.forEach((k, e) => finalSum += e);
  return x.length == a.length && finalSum == 0;
}
