class Validators {
  static bool hasMinLength(String text) => text.length >= 12;
  static bool hasUppercase(String text) => text.contains(RegExp(r'[A-Z]'));
  static bool hasLowercase(String text) => text.contains(RegExp(r'[a-z]'));
  static bool hasNumber(String text) => text.contains(RegExp(r'[0-9]'));
  static bool hasSpecial(String text) =>
      text.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\]'));

  static bool isStrongPassword(String text) =>
      hasMinLength(text) &&
      hasUppercase(text) &&
      hasLowercase(text) &&
      hasNumber(text) &&
      hasSpecial(text);

  static String? checkName(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? checkEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? checkPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone is required';
    }
    if (value.trim().length < 10) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? checkPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return null;
  }

  static String? checkStrongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!isStrongPassword(value)) {
      return 'Password is not strong enough';
    }
    return null;
  }

  static String? checkConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}
