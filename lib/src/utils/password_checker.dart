enum PasswordStrength { weak, medium, strong }

class PasswordStrengthChecker {
  static final List<String> _keyboardGroups = <String>{
    '!', '@', '#', r'$', '^', '&', '*', '(', ')',
    '%', '-', '_', '=', '+', '[', ']',
    '{', '}', ';', ':', "'", '"', ',', '<', '>',
    '.', '/', '?', r'\', '|', '~', '`', '€', '£', '￥',
  }.toList();

  static final List<String> _weakPasswords = ['password', 'admin', 'welcome', 'letmein', 'iloveyou', 'monkey', 'dragon'];
  static final List<String> _keyboardPatterns = ['qwertyuiop', 'asdfghjkl', 'zxcvbnm'];

  static int calculateScore(String password) {
    int score = 0;

    if (password.length >= 8 && password.length <= 12) {
      score += 10;
    } else if (password.length > 12 && password.length <= 16) {
      score += 20;
    }

    if (RegExp(r'[a-z]').hasMatch(password) && RegExp(r'[A-Z]').hasMatch(password)) score += 10;

    final digitCount = RegExp(r'\d').allMatches(password).length;
    if (digitCount == 1) {
      score += 10;
    } else if (digitCount > 1) {
      score += 20;
    }

    final symbolCount = _countSymbols(password);
    if (symbolCount == 1) {
      score += 10;
    } else if (symbolCount > 3) {
      score += 30;
    } else if (symbolCount > 1) {
      score += 20;
    }

    final hasBigLetters = RegExp(r'[A-Z]').hasMatch(password);
    final hasLetters = RegExp(r'[a-z]').hasMatch(password);
    final hasSymbols = symbolCount > 0;

    if (hasLetters && hasBigLetters && digitCount > 0 && !hasSymbols) score += 10;
    if (hasLetters && hasBigLetters && digitCount > 0 && hasSymbols) score += 30;

    if (_hasConsecutiveRepeats(password)) score -= 20;
    if (_hasConsecutiveNumbers(password)) score -= 20;
    if (_hasConsecutiveLetters(password)) score -= 20;
    if (_hasKeyboardPattern(password)) score -= 20;
    if (_hasWeakPasswords(password)) score -= 30;

    return score;
  }

  static PasswordStrength getStrength(String password) {
    final score = calculateScore(password);
    if (score >= 80) return PasswordStrength.strong;
    if (score >= 50) return PasswordStrength.medium;
    return PasswordStrength.weak;
  }

  static bool isValidPassword(String password) =>
      lengthCompliance(password) && azCompliance(password) && azUpperCompliance(password) && numCompliance(password);

  static bool lengthCompliance(String password) => password.length >= 8 && password.length <= 16;
  static bool azCompliance(String password) => RegExp(r'[a-z]').hasMatch(password);
  static bool azUpperCompliance(String password) => RegExp(r'[A-Z]').hasMatch(password);
  static bool numCompliance(String password) => RegExp(r'\d').hasMatch(password);

  static int _countSymbols(String password) =>
      password.split('').where((c) => _keyboardGroups.contains(c)).length;

  static bool _hasConsecutiveRepeats(String password) => RegExp(r'(.)\1\1').hasMatch(password);

  static bool _hasConsecutiveNumbers(String password) {
    for (int i = 0; i < password.length - 3; i++) {
      final sub = password.substring(i, i + 4);
      if (_isConsecutive(sub, '1234567890') || _isConsecutive(sub, '0987654321')) return true;
    }
    return false;
  }

  static bool _hasConsecutiveLetters(String password) {
    const alphabet = 'abcdefghijklmnopqrstuvwxyz';
    for (int i = 0; i <= password.length - 3; i++) {
      final sub = password.substring(i, i + 3).toLowerCase();
      if (_isConsecutive(sub, alphabet) || _isConsecutive(sub, alphabet.split('').reversed.join())) return true;
    }
    return false;
  }

  static bool _hasKeyboardPattern(String password) {
    for (final pattern in _keyboardPatterns) {
      for (int i = 0; i <= password.length - 4; i++) {
        final sub = password.substring(i, i + 4).toLowerCase();
        if (_isConsecutive(sub, pattern) || _isConsecutive(sub, pattern.split('').reversed.join())) return true;
      }
    }
    return false;
  }

  static bool _hasWeakPasswords(String password) =>
      _weakPasswords.any((p) => password.toLowerCase().contains(p.toLowerCase()));

  static bool _isConsecutive(String substring, String sequence) => sequence.contains(substring);
}
