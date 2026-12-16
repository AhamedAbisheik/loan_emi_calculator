
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:loan_emi_calculator/core/theme/app_theme.dart';

import '../../domain/entities/loan_emi.dart';

class EmiResultCard extends StatelessWidget {
  final LoanEmi result;

  const EmiResultCard({
    super.key,
    required this.result,
  });

  String _formatCurrency(double amount) {
    return NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2,
    ).format(amount);
  }

  @override
  Widget build(BuildContext context) {
    final principalPercentage =
        result.totalPayment > 0
            ? result.principal / result.totalPayment
            : 0.0;

    final interestPercentage =
        result.totalPayment > 0
            ? result.totalInterest / result.totalPayment
            : 0.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE5EAF2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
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

          _buildEmiHighlight(),

          const SizedBox(height: 24),

          _buildResultRow(
            'Loan Amount',
            _formatCurrency(result.principal),
          ),

          const Divider(height: 26),

          _buildResultRow(
            'Total Interest',
            _formatCurrency(result.totalInterest),
          ),

          const Divider(height: 26),

          _buildResultRow(
            'Total Payment',
            _formatCurrency(result.totalPayment),
            isBold: true,
          ),

          const Divider(height: 26),

          _buildResultRow(
            'Loan Tenure',
            '${result.tenure} Months',
          ),

          const SizedBox(height: 24),

          const Text(
            'Payment Breakdown',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),

          const SizedBox(height: 16),

         ClipRRect(
  borderRadius: BorderRadius.circular(10),
  child: LinearProgressIndicator(
    value: principalPercentage.clamp(0.0, 1.0),
    minHeight: 12,
    backgroundColor: const Color(0xFFFFA726),
    valueColor: const AlwaysStoppedAnimation<Color>(
      AppTheme.primaryColor,
    ),
  ),
),

          const SizedBox(height: 16),

          _buildLegend(
            color: AppTheme.primaryColor,
            label: 'Principal',
            percentage: principalPercentage,
            amount: result.principal,
          ),

          const SizedBox(height: 12),

          _buildLegend(
            color: const Color(0xFFFFA726),
            label: 'Interest',
            percentage: interestPercentage,
            amount: result.totalInterest,
          ),
        ],
      ),
    );
  }

  Widget _buildEmiHighlight() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2FF),
        borderRadius: BorderRadius.circular(16),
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
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _formatCurrency(result.monthlyEmi),
              style: const TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(
    String label,
    String value, {
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.secondaryTextColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 14,
              fontWeight:
                  isBold ? FontWeight.bold : FontWeight.w600,
              color: AppTheme.textColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegend({
    required Color color,
    required String label,
    required double percentage,
    required double amount,
  }) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.secondaryTextColor,
            ),
          ),
        ),
        Text(
          '${(percentage * 100).toStringAsFixed(1)}%',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            _formatCurrency(amount),
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.textColor,
            ),
          ),
        ),
      ],
    );
  }
}
