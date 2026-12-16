
import '../entities/loan_emi.dart';

abstract class LoanRepository {
  LoanEmi calculateEmi({
    required double principal,
    required double annualInterestRate,
    required int tenureMonths,
  });
}
