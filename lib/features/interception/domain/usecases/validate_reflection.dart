import 'package:dopamine_war/core/constants/app_constants.dart';

class ValidationResult {
  final bool isValid;
  final String? errorMessage;

  const ValidationResult({required this.isValid, this.errorMessage});

  factory ValidationResult.valid() => const ValidationResult(isValid: true);
  factory ValidationResult.invalid(String message) =>
      ValidationResult(isValid: false, errorMessage: message);
}

class ValidateReflection {
  ValidationResult validateText(String text) {
    if (text.trim().isEmpty) {
      return ValidationResult.invalid('Reflection cannot be empty');
    }

    if (text.trim().length < AppConstants.minimumReflectionCharacters) {
      return ValidationResult.invalid(
        'Write at least ${AppConstants.minimumReflectionCharacters} characters',
      );
    }

    return ValidationResult.valid();
  }

  ValidationResult validateTime(Duration elapsed) {
    if (elapsed.inSeconds < AppConstants.minimumReflectionTimeSeconds) {
      final remaining = AppConstants.minimumReflectionTimeSeconds - elapsed.inSeconds;
      return ValidationResult.invalid('Wait $remaining more seconds');
    }

    return ValidationResult.valid();
  }

  ValidationResult validateAll(String text, Duration elapsed) {
    final textValidation = validateText(text);
    if (!textValidation.isValid) return textValidation;

    final timeValidation = validateTime(elapsed);
    if (!timeValidation.isValid) return timeValidation;

    return ValidationResult.valid();
  }
}
