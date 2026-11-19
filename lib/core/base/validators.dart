abstract class AppValidators {
  AppValidators._();

  static String? required(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? 'Field cannot be empty';
    }
    return null;
  }

  static String? email(String? value, {String? message}) {
    final requiredCheck = required(value, message: message);
    if (requiredCheck != null) return requiredCheck;

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(value!.trim())) {
      return message ?? 'Enter a valid email address';
    }
    return null;
  }

  static String? number(String? value, {String? message}) {
    final requiredCheck = required(value, message: message);
    if (requiredCheck != null) return requiredCheck;

    if (double.tryParse(value!) == null) {
      return message ?? 'Enter a valid number';
    }
    return null;
  }
}
