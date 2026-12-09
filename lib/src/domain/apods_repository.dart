import 'package:fpdart/fpdart.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:hello_universe/src/domain/entities/apods_error.dart';

abstract class ApodsRepository {
  TaskEither<ApodsError, List<Apod>> fetchApods({
    required DateTime startDate,
    required DateTime endDate,
  });
}
