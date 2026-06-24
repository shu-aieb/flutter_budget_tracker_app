import 'package:budget_tracker/features/sip_calculation/domain/entities/sip_calculation_result_entity.dart';
import 'package:equatable/equatable.dart';

abstract class SIPCalculationState extends Equatable {
  const SIPCalculationState();

  @override
  List<Object?> get props => [];
}

class InitialState extends SIPCalculationState {}

class LoadingState extends SIPCalculationState {}

class ErrorState extends SIPCalculationState {
  final String message;

  const ErrorState({required this.message});
}

class SuccessState extends SIPCalculationState {
  final SIPCalculationResultEntity sipResult;

  const SuccessState(this.sipResult);

  @override
  List<Object?> get props => [sipResult];
}
