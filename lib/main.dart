
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/data/repositories/loan_repository_impl.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/domain/usecases/calculate_emi.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/presentation/bloc/loan_bloc.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/presentation/pages/loan_calculator_page.dart';

import 'core/theme/app_theme.dart';



void main() {
  final loanRepository = LoanRepositoryImpl();

  final calculateEmi = CalculateEmi(loanRepository);

  runApp(
    LoanEmiCalculatorApp(
      calculateEmi: calculateEmi,
    ),
  );
}

class LoanEmiCalculatorApp extends StatelessWidget {
  final CalculateEmi calculateEmi;

  const LoanEmiCalculatorApp({
    super.key,
    required this.calculateEmi,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoanBloc(
        calculateEmi: calculateEmi,
      ),
      child: MaterialApp(
        title: 'Loan EMI Calculator',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const LoanCalculatorPage(),
      ),
    );
  }
}
