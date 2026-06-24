import 'package:budget_tracker/core/errors/failure.dart';
import 'package:budget_tracker/features/sip_calculation/domain/entities/sip_calculation_entity.dart';
import 'package:dartz/dartz.dart';

abstract class SIPRepository {
  Future<Either<Failure, SIPCalculationEntity>> getLastSIP();

  Future<void> saveSIP(SIPCalculationEntity sipEntity);
}
