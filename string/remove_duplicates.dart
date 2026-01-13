void main() {
  // Q1. Remove duplicate characters from a string.
  print(removeDuplicates2("aaabbccccss"));
}

String removeDuplicates(String text) {
  return text.split("").toSet().join("");
}

//! Approach by ChatGPT

String removeDuplicates2(String text) {
  Set<String> chars = {};
  final buffer = StringBuffer();
  for (int i = 0; i < text.length; i++) {
    if (chars.add(text[i])) {
      buffer.write(text[i]);
    }
  }
  return buffer.toString();
}
