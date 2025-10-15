class Validator {
  static bool validateName(String text) {
    return text
        .contains(new RegExp(r"^[a-zA-Z]+(([',. -][a-zA-Z ])?[a-zA-Z]*)*$"));
  }

  static bool validateNumber(String text) {
    Pattern pattern = r'^\D?(\d{3})\D?\D?(\d{3})\D?(\d{4})$';
    RegExp regex = new RegExp("$pattern");
    return regex.hasMatch(text);
  }

  static bool validateEmail(String text) {
    Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    RegExp regex = new RegExp("$pattern");
    return regex.hasMatch(text);
  }

  static bool validatePassword(String text) {
    return text.toString().length >= 6;
  }

  static bool validatePasswordsMatch(String value1, String value2) {
    return value1 == value2;
  }

  static bool validateResetCode(String code) {
    return code.toString().length == 5;
  }

  static String? validateEmailAddress(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter email';
    }
    if (!validateEmail(text)) {
      return 'Please enter a valid email';
    }
    return null; // Return null if validation passes
  }
}
