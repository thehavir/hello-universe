import 'package:fpdart/fpdart.dart';
import 'package:hello_universe/src/data/apod_service.dart';
import 'package:hello_universe/src/data/models/apod_dto_extension.dart';
import 'package:hello_universe/src/domain/apods_repository.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:hello_universe/src/domain/entities/apods_error.dart';
import 'package:intl/intl.dart';

class ApodsRepositoryImpl implements ApodsRepository {
  const ApodsRepositoryImpl({required this._apodService});

  /// The date format the APOD API expects in query parameters.
  static final _apiDateFormat = DateFormat('yyyy-MM-dd');

  final ApodService _apodService;

  @override
  TaskEither<ApodsError, List<Apod>> fetchApods({
    required DateTime startDate,
    required DateTime endDate,
  }) => TaskEither.tryCatch(
    () async => (await _apodService.fetchApods(
      startDate: _apiDateFormat.format(startDate),
      endDate: _apiDateFormat.format(endDate),
    )).map((data) => data.toEntity()).toList(),
    ApodsError.new,
  );
}
