import 'package:budget_tracker/core/errors/failure.dart';
import 'package:budget_tracker/features/sip_calculation/domain/entities/sip_calculation_entity.dart';
import 'package:dartz/dartz.dart';
import 'dart:math' as math;

import '../repositories/sip_repository.dart';

class CalculateSIPUseCase {
  final SIPRepository repository;

  CalculateSIPUseCase(this.repository);

  Future<Either<Failure, SIPCalculationEntity>> call(
    int monthlyInvestment,
    final int annualReturnRate,
    final int investmentTime,
  ) async {
    try {
      int totalMonth = investmentTime * 12;
      double monthlyRate = annualReturnRate / 12 / 100;

      double futureValue =
          monthlyInvestment *
          ((math.pow(1 + monthlyRate, totalMonth) - 1) / monthlyRate) *
          (1 + monthlyRate);

      int investedAmount = monthlyInvestment * totalMonth;
      int totalValue = futureValue.round();
      int estimatedReturn = totalValue - investedAmount;

      return Right(
        SIPCalculationEntity(
          monthlyInvestment: monthlyInvestment,
          annualReturnRate: annualReturnRate,
          investmentTime: investmentTime,
          investmentAmount: investedAmount,
          estimatedReturn: estimatedReturn,
          totalValue: totalValue,
        ),
      );
    } catch (e) {
      return Left(MathFailure(e.toString()));
    }
  }
}
