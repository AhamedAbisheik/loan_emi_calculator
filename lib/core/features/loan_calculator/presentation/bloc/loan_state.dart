
import 'package:equatable/equatable.dart';

import '../../domain/entities/loan_emi.dart';

abstract class LoanState extends Equatable {
  const LoanState();

  @override
  List<Object?> get props => [];
}

class LoanInitialState extends LoanState {
  const LoanInitialState();
}

class LoanLoadingState extends LoanState {
  const LoanLoadingState();
}

class LoanSuccessState extends LoanState {
  final LoanEmi loanEmi;

  const LoanSuccessState(this.loanEmi);

  @override
  List<Object?> get props => [loanEmi];
}

class LoanErrorState extends LoanState {
  final String message;

  const LoanErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
