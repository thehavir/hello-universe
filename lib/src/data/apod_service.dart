// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:chopper/chopper.dart';
import 'package:hello_universe/src/data/models/apod_dto.dart';

part 'apod_service.chopper.dart';

@ChopperApi()
abstract class ApodService extends ChopperService {
  @Get(path: '/apods')
  Future<List<ApodDto>> fetchApods({
    @Query('start_date') required String startDate,
    @Query('end_date') required String endDate,
  });
}

abstract class ApodServiceProvider {
  ApodService create();
}

class ApodServiceProviderImpl implements ApodServiceProvider {
  ApodServiceProviderImpl({required this._chopperClient});

  final ChopperClient _chopperClient;

  @override
  ApodService create() => _$ApodService(_chopperClient);
}
