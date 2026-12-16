// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/data/repositories/loan_repository_impl.dart';
import 'package:loan_emi_calculator/core/features/loan_calculator/domain/usecases/calculate_emi.dart';
import 'package:loan_emi_calculator/main.dart';



import 'package:flutter_test/flutter_test.dart';
import 'package:loan_emi_calculator/main.dart';

void main() {
  testWidgets('Loan EMI Calculator app loads successfully',
      (WidgetTester tester) async {
    final repository = LoanRepositoryImpl();
    final calculateEmi = CalculateEmi(repository);

    await tester.pumpWidget(
      LoanEmiCalculatorApp(
        calculateEmi: calculateEmi,
      ),
    );

    expect(find.text('Loan Calculator'), findsOneWidget);
    expect(find.text('Loan Amount'), findsOneWidget);
    expect(find.text('Interest Rate'), findsOneWidget);
    expect(find.text('Loan Tenure'), findsOneWidget);
    expect(find.text('Calculate EMI'), findsOneWidget);
  });
}
