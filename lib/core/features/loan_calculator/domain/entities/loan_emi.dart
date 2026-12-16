
import 'package:equatable/equatable.dart';

class LoanEmi extends Equatable {
  final double principal;
  final double interestRate;
  final int tenure;
  final double monthlyEmi;
  final double totalInterest;
  final double totalPayment;

  const LoanEmi({
    required this.principal,
    required this.interestRate,
    required this.tenure,
    required this.monthlyEmi,
    required this.totalInterest,
    required this.totalPayment,
  });

  @override
  List<Object> get props => [
        principal,
        interestRate,
        tenure,
        monthlyEmi,
        totalInterest,
        totalPayment,
      ];
}
