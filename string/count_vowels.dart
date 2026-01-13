void main() {
  // Q1. Count vowels and consonants in a string.
  getOutput("Hello! Learning Dart...");
}

void getOutput(String text) {
  List<String> vowels = ['a', 'e', 'i', 'o', 'u'];
  RegExp exp = RegExp(r'[a-z]');
  int vowelsCount = 0;
  int consonantsCount = 0;
  for (int i = 0; i < text.length; i++) {
    String c = text[i].toLowerCase();
    if (exp.hasMatch(c) && vowels.contains(c)) {
      vowelsCount++;
    } else if (exp.hasMatch(c)) {
      consonantsCount++;
    }
  }
  print(
    "Total number of vowels are $vowelsCount, consonants are $consonantsCount",
  );
}
