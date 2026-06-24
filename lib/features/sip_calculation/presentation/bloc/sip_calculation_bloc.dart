import 'package:budget_tracker/features/sip_calculation/domain/repositories/sip_repository.dart';
import 'package:budget_tracker/features/sip_calculation/presentation/bloc/sip_calculation_event.dart';
import 'package:budget_tracker/features/sip_calculation/presentation/bloc/sip_calculation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SIPCalculationBloc
    extends Bloc<SIPCalculationEvent, SIPCalculationState> {
  final SIPRepository repository;
}
