import 'package:budget_tracker/core/errors/exception.dart';
import 'package:budget_tracker/core/errors/failure.dart';
import 'package:budget_tracker/features/sip_calculation/data/datasources/sip_local_data_source.dart';
import 'package:budget_tracker/features/sip_calculation/domain/entities/sip_calculation_entity.dart';
import 'package:budget_tracker/features/sip_calculation/domain/repositories/sip_repository.dart';
import 'package:dartz/dartz.dart';

class SIPRepositoryImpl implements SIPRepository {
  final SIPLocalDataSource localDataSource;

  SIPRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, SIPCalculationEntity>> getLastSIP() async {
    try {
      SIPCalculationEntity sipEntity = await localDataSource.getLastSIP();
      return Right(sipEntity);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<void> saveSIP(SIPCalculationEntity sipEntity) async {
    await localDataSource.cacheLastSIP(sipEntity);
  }
}
