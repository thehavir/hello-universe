import 'package:hello_universe/src/presentation/apod_full_size/apod_full_size_screen_arguments.dart';
import 'package:test/test.dart';

import '../../../test_doubles/test_models.dart';

void main() {
  test('is equal when all fields are equal', () {
    expect(
      TestModels.apodFullSizeScreenArguments(),
      TestModels.apodFullSizeScreenArguments(),
    );
  });

  <String, ApodFullSizeScreenArguments>{
    'url': TestModels.apodFullSizeScreenArguments(url: 'other'),
    'date': TestModels.apodFullSizeScreenArguments(date: DateTime(2001)),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(TestModels.apodFullSizeScreenArguments()));
    });
  });
}
