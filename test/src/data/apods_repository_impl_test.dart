import 'package:built_collection/built_collection.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hello_universe/src/data/apod_service.dart';
import 'package:hello_universe/src/data/apods_repository_impl.dart';
import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:hello_universe/src/domain/entities/apods_error.dart';
import 'package:hello_universe/src/domain/apods_repository.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import '../../test_doubles/test_models.dart';
import 'apods_repository_impl_test.mocks.dart';

late _ArrangeBuilder _builder;

@GenerateNiceMocks([MockSpec<ApodService>()])
void main() {
  final startDate = DateTime(2020, 2, 5);
  final endDate = DateTime(2020, 2, 25);
  setUp(() => _builder = _ArrangeBuilder());

  test('can be created', () {
    final tested = _builder.createTested();

    expect(tested, isA<ApodsRepositoryImpl>());
  });

  group('fetchApods', () {
    test('returns $TaskEither', () {
      final tested = _builder.createTested();

      final result = tested.fetchApods(startDate: startDate, endDate: endDate);

      expect(result, isA<TaskEither>());
    });

    group('on run on $TaskEither', () {
      test('calls fetchApods on $ApodService '
          'with dates in the API format', () async {
        final tested = _builder.createTested();

        await tested
            .fetchApods(
              startDate: DateTime(2000, 10, 2, 23, 59),
              endDate: DateTime(2000, 10, 22),
            )
            .run();

        verify(
          _builder.apodService.fetchApods(
            startDate: '2000-10-02',
            endDate: '2000-10-22',
          ),
        ).called(1);
      });

      test('returns ${List<Apod>} on success', () async {
        const title = 'Mars!';
        final apods = BuiltList<ApodDto>.from([
          TestModels.apodDto(title: title),
        ]);
        _builder.withApodServiceFetchApodsSuccess(result: apods);
        final tested = _builder.createTested();

        final taskResult = await tested
            .fetchApods(startDate: startDate, endDate: endDate)
            .run();

        expect((taskResult as Right).value, [TestModels.apod(title: title)]);
      });

      test('returns $ApodsError on failure', () async {
        final error = Exception('Aliens attack!');
        _builder.withApodServiceFetchApodsFailure(error: error);
        final tested = _builder.createTested();

        final taskResult = await tested
            .fetchApods(startDate: startDate, endDate: endDate)
            .run();

        expect(
          (taskResult as Left).value,
          isA<ApodsError>().having((p) => p.error, 'error', error),
        );
      });
    });
  });
}

class _ArrangeBuilder {
  final apodService = MockApodService();

  void withApodServiceFetchApodsSuccess({BuiltList<ApodDto>? result}) {
    when(
      _builder.apodService.fetchApods(
        startDate: anyNamed('startDate'),
        endDate: anyNamed('endDate'),
      ),
    ).thenAnswer(
      (_) async =>
          Future.value(result ?? BuiltList.from([TestModels.apodDto()])),
    );
  }

  void withApodServiceFetchApodsFailure({Object? error}) {
    when(
      _builder.apodService.fetchApods(
        startDate: anyNamed('startDate'),
        endDate: anyNamed('endDate'),
      ),
    ).thenThrow(error ?? Exception('error'));
  }

  ApodsRepository createTested({ApodService? apodService}) =>
      ApodsRepositoryImpl(apodService: apodService ?? this.apodService);
}
