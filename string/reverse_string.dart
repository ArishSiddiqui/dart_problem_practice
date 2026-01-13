void main() {
  // Q1. Reverse a given string.
  print(reversedString("Hello!"));
  // Q2. Check whether a string is a palindrome.
  print(isStringPalindrome("Mom"));
}

bool isStringPalindrome(String text) {
  if (text.trim().isEmpty) {
    return true;
  }
  String rText = reversedString(text);
  return rText.toLowerCase() == text.toLowerCase();
}

String reversedString(String text) {
  if (text.trim().isEmpty) {
    return "";
  }
  String reversed = "";
  for (int i = text.length - 1; i >= 0; i--) {
    reversed += text[i];
  }
  return reversed;
}
