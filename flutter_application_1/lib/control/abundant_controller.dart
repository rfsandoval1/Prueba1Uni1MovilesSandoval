import '../model/abundant_model.dart';

class AbundantResult {
  final bool isValid;
  final String? error; // validation error
  final bool? isAbundant;
  final List<int>? divisors;
  final int? sum;

  AbundantResult({
    required this.isValid,
    this.error,
    this.isAbundant,
    this.divisors,
    this.sum,
  });
}

class AbundantController {
  /// Returns an [AbundantResult] containing either an error or the computed values.
  AbundantResult check(String input) {
    final String trimmed = input.trim();
    if (trimmed.isEmpty) {
      return AbundantResult(isValid: false, error: 'Ingrese un número.');
    }

    final int? value = int.tryParse(trimmed);
    if (value == null) {
      return AbundantResult(
        isValid: false,
        error: 'Formato inválido. Ingrese un entero.',
      );
    }

    if (value <= 0) {
      return AbundantResult(
        isValid: false,
        error: 'El número debe ser positivo (> 0).',
      );
    }

    final List<int> divisors = AbundantModel.properDivisors(value);
    final int sum = divisors.fold(0, (a, b) => a + b);
    final bool abundant = sum > value;
    return AbundantResult(
      isValid: true,
      isAbundant: abundant,
      divisors: divisors,
      sum: sum,
    );
  }
}
