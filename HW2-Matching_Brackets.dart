bool isBalanced(String s) {
  final stack = <String>[];
  final pairs = {')': '(', ']': '[', '}': '{'};

  for (final codePoint in s.runes) {
    final ch = String.fromCharCode(codePoint);
    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
    } else if (pairs.containsKey(ch)) {
      if (stack.isEmpty) return false;
      final last = stack.removeLast();
      if (last != pairs[ch]) return false;
    }
  }
  return stack.isEmpty;
}

void main() {
  final examples = {
    '{what is (42)}?': 'Balanced',
    '[text}': 'Not balanced',
    '{[[(a)b]c]d}': 'Balanced',
  };

  for (final e in examples.entries) {
    print('${e.key} -> ${isBalanced(e.key) ? 'Balanced' : 'Not balanced'}');
  }
}
