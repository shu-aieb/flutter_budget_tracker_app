import 'package:budget_tracker/core/errors/exception.dart';

import '../../domain/entities/sip_calculation_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class SIPLocalDataSource {
  Future<void> cacheLastSIP(SIPCalculationEntity sipEntity);
  Future<SIPCalculationEntity> getLastSIP();
}

class SIPLocalDataSourceImpl implements SIPLocalDataSource {
  static const String boxName = 'sip_calculation';

  @override
  Future<void> cacheLastSIP(SIPCalculationEntity sipEntity) async {
    final box = await Hive.openBox<SIPCalculationEntity>(boxName);
    box.clear();
    box.add(sipEntity);
  }

  @override
  Future<SIPCalculationEntity> getLastSIP() async {
    final box = await Hive.openBox<SIPCalculationEntity>(boxName);
    if (box.isEmpty) {
      throw CacheException('No Local Data Found');
    }
    return box.values.first;
  }
}
