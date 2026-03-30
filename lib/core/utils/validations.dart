import 'package:intl/intl.dart';

class Validations {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? value,
    String? originalPassword,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != originalPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Name validation
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }
    final nameRegex = RegExp(r'^[a-zA-Z\s]+$'); // only letters & spaces
    if (!nameRegex.hasMatch(value)) {
      return 'Name can only contain letters and spaces';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters long';
    }
    return null;
  }

  // Date of Birth validation
  static String? dob(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your date of birth';
    }
    try {
      final enteredDate = DateFormat('d-MMM-yyyy').parseStrict(value);
      final today = DateTime.now();
      if (enteredDate.isAfter(today)) {
        return 'Date of birth cannot be in the future';
      }
      final age = today.year - enteredDate.year;
      if (age < 18 ||
          (age == 18 &&
              today.isBefore(
                DateTime(today.year, enteredDate.month, enteredDate.day),
              ))) {
        return 'You must be at least 18 years old';
      }
    } catch (e) {
      return 'Please select a valid date of birth';
    }
    return null;
  }


}
