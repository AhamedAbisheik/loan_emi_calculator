
import '../../domain/entities/loan_emi.dart';
import '../../domain/repositories/loan_repository.dart';

class LoanRepositoryImpl implements LoanRepository {
  @override
  LoanEmi calculateEmi({
    required double principal,
    required double annualInterestRate,
    required int tenureMonths,
  }) {
    if (!principal.isFinite || principal <= 0) {
      throw ArgumentError('Loan amount must be greater than zero.');
    }

    if (!annualInterestRate.isFinite || annualInterestRate < 0) {
      throw ArgumentError('Interest rate cannot be negative.');
    }

    if (tenureMonths <= 0) {
      throw ArgumentError('Tenure must be greater than zero.');
    }

    final monthlyRate = annualInterestRate / 12 / 100;

    final double emi;

    if (monthlyRate == 0) {
      emi = principal / tenureMonths;
    } else {
      final factor = _power(1 + monthlyRate, tenureMonths);

      emi = principal *
          monthlyRate *
          factor /
          (factor - 1);
    }

    final totalPayment = emi * tenureMonths;
    final totalInterest = totalPayment - principal;

    return LoanEmi(
      principal: principal,
      interestRate: annualInterestRate,
      tenure: tenureMonths,
      monthlyEmi: emi,
      totalInterest: totalInterest,
      totalPayment: totalPayment,
    );
  }

  double _power(double base, int exponent) {
    return _integerPower(base, exponent);
  }

  double _integerPower(double base, int exponent) {
    var result = 1.0;

    for (var i = 0; i < exponent; i++) {
      result *= base;
    }

    return result;
  }
}
