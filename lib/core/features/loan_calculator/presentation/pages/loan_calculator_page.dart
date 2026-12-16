
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loan_emi_calculator/core/constants/app_constants.dart';
import 'package:loan_emi_calculator/core/theme/app_theme.dart';
import '../bloc/loan_bloc.dart';
import '../bloc/loan_event.dart';
import '../bloc/loan_state.dart';
import '../widgets/loan_input_field.dart';
import '../widgets/emi_result_card.dart';

class LoanCalculatorPage extends StatefulWidget {
  const LoanCalculatorPage({super.key});

  @override
  State<LoanCalculatorPage> createState() =>
      _LoanCalculatorPageState();
}

class _LoanCalculatorPageState
    extends State<LoanCalculatorPage> {
  final _formKey = GlobalKey<FormState>();

  final _amountController = TextEditingController();
  final _interestController = TextEditingController();
  final _tenureController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _interestController.dispose();
    _tenureController.dispose();
    super.dispose();
  }

  String? _validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter loan amount';
    }

    final amount = double.tryParse(value.trim());

    if (amount == null || !amount.isFinite || amount <= 0) {
      return 'Enter a valid amount greater than zero';
    }

    return null;
  }

  String? _validateInterest(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter interest rate';
    }

    final rate = double.tryParse(value.trim());

    if (rate == null || !rate.isFinite || rate < 0) {
      return 'Enter a valid non-negative interest rate';
    }

    return null;
  }

  String? _validateTenure(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter loan tenure';
    }

    final tenure = int.tryParse(value.trim());

    if (tenure == null || tenure <= 0) {
      return 'Enter valid tenure in months';
    }

    return null;
  }

  void _calculateEmi() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    context.read<LoanBloc>().add(
      LoanCalculateEvent(
        principal: double.parse(_amountController.text.trim()),
        interestRate: double.parse(_interestController.text.trim()),
        tenureMonths: int.parse(_tenureController.text.trim()),
      ),
    );
  }

  void _resetCalculator() {
    _amountController.clear();
    _interestController.clear();
    _tenureController.clear();

    _formKey.currentState?.reset();

    context.read<LoanBloc>().add(
      const LoanResetEvent(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1769E0),
            Color(0xFF4793F5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.account_balance,
            color: Colors.white,
            size: 36,
          ),
          SizedBox(height: 18),
          Text(
            'Smart Loan Planning',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Calculate your EMI and plan your finances with confidence.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.appName,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              AppConstants.appSubtitle,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.secondaryTextColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _resetCalculator,
            tooltip: 'Reset',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 600,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),

                        const SizedBox(height: 28),

                        const Text(
                          'Calculate your loan EMI',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textColor,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Enter your loan details to calculate your monthly payment.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.secondaryTextColor,
                          ),
                        ),

                        const SizedBox(height: 24),

                        LoanInputField(
                          label: AppConstants.loanAmount,
                          hint: 'Enter loan amount',
                          controller: _amountController,
                          icon: Icons.account_balance_wallet_outlined,
                          prefix: '₹ ',
                          validator: _validateAmount,
                        ),

                        const SizedBox(height: 18),

                        LoanInputField(
                          label: AppConstants.interestRate,
                          hint: 'Enter annual interest rate',
                          controller: _interestController,
                          icon: Icons.percent,
                          suffix: '%',
                          allowDecimal: true,
                          validator: _validateInterest,
                        ),

                        const SizedBox(height: 18),

                        LoanInputField(
                          label: AppConstants.loanTenure,
                          hint: 'Enter tenure in months',
                          controller: _tenureController,
                          icon: Icons.calendar_month_outlined,
                          suffix: 'Months',
                          validator: _validateTenure,
                        ),

                        const SizedBox(height: 28),

                        BlocConsumer<LoanBloc, LoanState>(
                          listener: (context, state) {
                            if (state is LoanErrorState) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(state.message),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          builder: (context, state) {
                            return ElevatedButton(
                              onPressed:
                                  state is LoanLoadingState
                                      ? null
                                      : _calculateEmi,
                              child: state is LoanLoadingState
                                  ? const SizedBox(
                                      height: 22,
                                      width: 22,
                                      child:
                                          CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      AppConstants.calculateEmi,
                                    ),
                            );
                          },
                        ),

                        const SizedBox(height: 28),

                        BlocBuilder<LoanBloc, LoanState>(
                          builder: (context, state) {
                            if (state is LoanSuccessState) {
                              return EmiResultCard(
                                result: state.loanEmi,
                              );
                            }

                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(18),
                                border: Border.all(
                                  color: const Color(0xFFE5EAF2),
                                ),
                              ),
                              child: const Text(
                                'Your EMI summary will appear here after calculation.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppTheme.secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
