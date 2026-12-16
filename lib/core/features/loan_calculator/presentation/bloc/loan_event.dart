
import 'package:equatable/equatable.dart';

abstract class LoanEvent extends Equatable {
  const LoanEvent();

  @override
  List<Object> get props => [];
}

class LoanCalculateEvent extends LoanEvent {
  final double principal;
  final double interestRate;
  final int tenureMonths;

  const LoanCalculateEvent({
    required this.principal,
    required this.interestRate,
    required this.tenureMonths,
  });

  @override
  List<Object> get props => [
        principal,
        interestRate,
        tenureMonths,
      ];
}

class LoanResetEvent extends LoanEvent {
  const LoanResetEvent();
}
