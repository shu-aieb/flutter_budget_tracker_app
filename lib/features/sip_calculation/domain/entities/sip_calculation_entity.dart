import 'package:budget_tracker/features/sip_calculation/presentation/bloc/sip_calculation_event.dart';
import 'package:equatable/equatable.dart';

class SIPCalculationEntity extends Equatable {
  final int monthlyInvestment;
  final int annualReturnRate;
  final int investmentTime;

  final int investmentAmount;
  final int estimatedReturn;
  final int totalValue;

  const SIPCalculationEntity({
    required this.monthlyInvestment,
    required this.annualReturnRate,
    required this.investmentTime,

    required this.investmentAmount,
    required this.estimatedReturn,
    required this.totalValue,
  });

  @override
  List<Object?> get props => [
    monthlyInvestment,
    annualReturnRate,
    investmentTime,

    investmentAmount,
    estimatedReturn,
    totalValue,
  ];
}
