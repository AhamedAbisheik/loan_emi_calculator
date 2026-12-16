
// import 'package:flutter_test/flutter_test.dart';
// import 'package:loan_emi_calculator/core/features/loan_calculator/data/repositories/loan_repository_impl.dart';


// void main() {
//   late LoanRepositoryImpl repository;

//   setUp(() {
//     repository = LoanRepositoryImpl();
//   });

//   group('Loan EMI Calculation Tests', () {

//     test('Should calculate EMI correctly', () {
//       final result = repository.calculateEmi(
//         principal: 500000,
//         annualInterestRate: 10,
//         tenureMonths: 60,
//       );

//       expect(result.monthlyEmi, closeTo(10623.52, 0.01));
//       expect(result.totalPayment, closeTo(637411.20, 0.1));
//       expect(result.totalInterest, closeTo(137411.20, 0.1));
//     });

//     test('Should calculate EMI with zero interest', () {
//       final result = repository.calculateEmi(
//         principal: 120000,
//         annualInterestRate: 0,
//         tenureMonths: 12,
//       );

//       expect(result.monthlyEmi, 10000);
//       expect(result.totalInterest, closeTo(0, 0.001));
//       expect(result.totalPayment, 120000);
//     });

//     test('Should reject zero loan amount', () {
//       expect(
//         () => repository.calculateEmi(
//           principal: 0,
//           annualInterestRate: 10,
//           tenureMonths: 12,
//         ),
//         throwsArgumentError,
//       );
//     });

//     test('Should reject negative interest rate', () {
//       expect(
//         () => repository.calculateEmi(
//           principal: 100000,
//           annualInterestRate: -5,
//           tenureMonths: 12,
//         ),
//         throwsArgumentError,
//       );
//     });

//     test('Should reject zero tenure', () {
//       expect(
//         () => repository.calculateEmi(
//           principal: 100000,
//           annualInterestRate: 10,
//           tenureMonths: 0,
//         ),
//         throwsArgumentError,
//       );
//     });
//   });
// }
