
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/calculate_emi.dart';
import 'loan_event.dart';
import 'loan_state.dart';

class LoanBloc extends Bloc<LoanEvent, LoanState> {
  final CalculateEmi calculateEmi;

  LoanBloc({
    required this.calculateEmi,
  }) : super(const LoanInitialState()) {
    on<LoanCalculateEvent>(_onCalculateEmi);
    on<LoanResetEvent>(_onReset);
  }

  void _onCalculateEmi(
    LoanCalculateEvent event,
    Emitter<LoanState> emit,
  ) {
    emit(const LoanLoadingState());

    try {
      final result = calculateEmi(
        principal: event.principal,
        annualInterestRate: event.interestRate,
        tenureMonths: event.tenureMonths,
      );

      emit(LoanSuccessState(result));
    } on ArgumentError catch (error) {
      emit(LoanErrorState(error.message.toString()));
    } catch (_) {
      emit(
        const LoanErrorState(
          'Unable to calculate EMI. Please try again.',
        ),
      );
    }
  }

  void _onReset(
    LoanResetEvent event,
    Emitter<LoanState> emit,
  ) {
    emit(const LoanInitialState());
  }
}
