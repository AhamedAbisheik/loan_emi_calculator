
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:loan_emi_calculator/core/constants/app_constants.dart';
import 'package:loan_emi_calculator/core/theme/app_theme.dart';


import '../bloc/loan_bloc.dart';
import '../bloc/loan_event.dart';
import '../bloc/loan_state.dart';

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

  final _currencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  @override
  void dispose() {
    _amountController.dispose();
    _interestController.dispose();
    _tenureController.dispose();
    super.dispose();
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

    context.read<LoanBloc>().add(
      const LoanResetEvent(),
    );

    _formKey.currentState?.reset();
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
            tooltip: 'Reset calculator',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWelcomeCard(),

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

                _buildInput(
                  label: AppConstants.loanAmount,
                  hint: 'Enter loan amount',
                  controller: _amountController,
                  icon: Icons.account_balance_wallet_outlined,
                  prefix: '₹ ',
                  validator: _validateAmount,
                  decimal: false,
                ),

                const SizedBox(height: 18),

                _buildInput(
                  label: AppConstants.interestRate,
                  hint: 'Enter annual interest rate',
                  controller: _interestController,
                  icon: Icons.percent,
                  suffix: '%',
                  validator: _validateInterest,
                  decimal: true,
                ),

                const SizedBox(height: 18),

                _buildInput(
                  label: AppConstants.loanTenure,
                  hint: 'Enter tenure in months',
                  controller: _tenureController,
                  icon: Icons.calendar_month_outlined,
                  suffix: 'Months',
                  validator: _validateTenure,
                  decimal: false,
                ),

                const SizedBox(height: 28),

                BlocConsumer<LoanBloc, LoanState>(
                  listener: (context, state) {
                    if (state is LoanErrorState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: state is LoanLoadingState
                          ? null
                          : _calculateEmi,
                      child: state is LoanLoadingState
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(AppConstants.calculateEmi),
                    );
                  },
                ),

                const SizedBox(height: 24),

                BlocBuilder<LoanBloc, LoanState>(
                  builder: (context, state) {
                    if (state is LoanSuccessState) {
                      return _buildResultCard(state);
                    }

                    if (state is LoanErrorState) {
                      return _buildEmptyResult(
                        'Please check your loan details.',
                      );
                    }

                    return _buildEmptyResult(
                      'Enter loan details to see your results.',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1769E0),
            Color(0xFF4793F5),
          ],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.account_balance,
            color: Colors.white,
            size: 34,
          ),
          SizedBox(height: 16),
          Text(
            'Smart Loan Planning',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Calculate your monthly EMI and plan your finances better.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    required String? Function(String?) validator,
    String? prefix,
    String? suffix,
    bool decimal = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(
            decimal: decimal,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: AppTheme.secondaryTextColor,
            ),
            prefixText: prefix,
            suffixText: suffix,
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildResultCard(LoanSuccessState state) {
    final result = state.loanEmi;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE5EAF2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your EMI Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF2FF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                const Text(
                  'Monthly EMI',
                  style: TextStyle(
                    color: AppTheme.secondaryTextColor,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _currencyFormat.format(result.monthlyEmi),
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          _buildResultRow(
            'Loan Amount',
            _currencyFormat.format(result.principal),
          ),

          const Divider(height: 24),

          _buildResultRow(
            'Total Interest',
            _currencyFormat.format(result.totalInterest),
          ),

          const Divider(height: 24),

          _buildResultRow(
            'Total Payment',
            _currencyFormat.format(result.totalPayment),
          ),

          const SizedBox(height: 8),

          _buildResultRow(
            'Loan Tenure',
            '${result.tenure} Months',
          ),

          const SizedBox(height: 8),

          _buildResultRow(
            'Interest Rate',
            '${result.interestRate}% p.a.',
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.secondaryTextColor,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyResult(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE5EAF2),
        ),
      ),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppTheme.secondaryTextColor,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
