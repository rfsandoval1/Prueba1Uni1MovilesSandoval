class AbundantModel {
  static List<int> properDivisors(int n) {
    if (n <= 1) return <int>[];
    final Set<int> divisors = <int>{1};
    final int limit = n ~/ 2;
    for (int i = 2; i <= limit; i++) {
      if (n % i == 0) divisors.add(i);
    }
    final List<int> list = divisors.toList()..sort();
    return list;
  }

  static bool isAbundant(int n) {
    if (n <= 0) return false;
    final List<int> divs = properDivisors(n);
    final int sum = divs.fold(0, (a, b) => a + b);
    return sum > n;
  }
}
