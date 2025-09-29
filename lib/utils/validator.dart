class AppValidator {
  static String? validate({
    required String input,
    required AppValidatorName validName,
  }) {
    if (validName == AppValidatorName.email) {
      if (input.isEmpty) {
        return 'Email is required';
      } else if (!gmailRegex.hasMatch(input)) {
        return 'Please enter a valid Gmail address';
      }
    }

    if (validName == AppValidatorName.password) {
      if (input.isEmpty) {
        return 'Password is required';
      } else if (input.length < 6) {
        return 'Password must be at least 6 Digits';
      }
    }

    return null;
  }
}

final gmailRegex = RegExp(
  r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
);

enum AppValidatorName { email, password }
