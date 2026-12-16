
import '../entities/loan_emi.dart';
import '../repositories/loan_repository.dart';

class CalculateEmi {
  final LoanRepository repository;

  CalculateEmi(this.repository);

  LoanEmi call({
    required double principal,
    required double annualInterestRate,
    required int tenureMonths,
  }) {
    return repository.calculateEmi(
      principal: principal,
      annualInterestRate: annualInterestRate,
      tenureMonths: tenureMonths,
    );
  }
}
