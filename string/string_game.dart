void main() {
  // Q1. Find the longest word in a sentence.
  print(getLongestWord("longest word in a sentence."));
  // Q2. Replace all spaces in a string with a given character.
  print(replaceSpace("longest word in a sentence.", "#"));
}

String getLongestWord(String text) {
  if (text.trim().isEmpty) {
    return "";
  }
  String formattedText = text.replaceAll(RegExp(r'[^a-zA-Z0-9_ ]'), "");
  formattedText = formattedText.replaceAll(RegExp(r' {2,}'), " ");
  List<String> words = formattedText.split(" ");
  String longestWord = "";
  for (String word in words) {
    if (word.length > longestWord.length) {
      longestWord = word;
    }
  }
  return longestWord;
}

String getLongestWord2(String text) {
  if (text.trim().isEmpty) {
    return "";
  }
  String formattedText = text.replaceAll(RegExp(r'[^a-zA-Z0-9_ ]'), "");
  formattedText = formattedText.replaceAll(RegExp(r' {2,}'), " ");
  String longestWord = "";
  int count = 0;
  for (int i = 0; i < formattedText.length; i++) {
    if (formattedText[i] == " " || i == formattedText.length - 1) {
      print(formattedText.substring(i - count, i));
      // if (count > longestWord.length) {
      //   longestWord = formattedText.substring(i - count, i);
      // }
      count = 0;
    } else {
      count++;
    }
  }
  return longestWord;
}

String replaceSpace(String text, String replace) {
  return text.replaceAll(" ", replace);
}
