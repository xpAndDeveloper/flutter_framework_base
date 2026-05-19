abstract class RegExpUtil {
  static final RegExp email = RegExp(r'^[\w\-]+(\.[\w\-]+)*@[\w\-]+(\.[\w\-]+)+$');
  static final RegExp number = RegExp(r'^[0-9]+$');
  static final RegExp decimal = RegExp(r'^[.0-9]+$');
  static final RegExp enNum = RegExp(r'''^[a-zA-Z0-9\s\|\"\"\'\•\'\£\¥\€\~\/\!\@\#\$\%\^\&\*\(\)\_\+\\\-\=\[\]\{\}\;\:\'\"\,\.\…\<\>\?]+$''');
  static final RegExp notEastAsiaCharacter = RegExp(r'^[^⺀-鿿]+$');
  static final RegExp enNumComma = RegExp(r'^[.a-zA-Z\s,0-9]*$');
  static final RegExp enName = RegExp(r'^[a-zA-Z\s*#]+$');
  static final RegExp en = RegExp(r'^[A-Za-z]+$');
  static final RegExp swiftBic = RegExp(r'^[A-Z]{4}[A-Z]{2}[0-9A-Z]{2}([0-9A-Z]{0,3})?$');
  static final RegExp enNumDash = RegExp(r'^[.a-zA-Z\s0-9-]*$');
  static final RegExp enNumOnly = RegExp(r'^[a-zA-Z0-9]*$');

  static bool isEmail(String input) => email.hasMatch(input);
  static bool isNumber(String input) => number.hasMatch(input);
  static bool isSwiftBic(String input) => swiftBic.hasMatch(input);
}
