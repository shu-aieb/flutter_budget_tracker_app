import 'package:equatable/equatable.dart';

abstract class SIPCalculationEvent extends Equatable {
  const SIPCalculationEvent();

  @override
  List<Object> get props => [];
}

class CalculateSIP extends SIPCalculationEvent {
  final int monthlyInvestment;
  final int annualReturnRate;
  final int investmentTime;

  const CalculateSIP({
    required this.monthlyInvestment,
    required this.annualReturnRate,
    required this.investmentTime,
  });

  @override
  List<Object> get props => [
    monthlyInvestment,
    annualReturnRate,
    investmentTime,
  ];
}
