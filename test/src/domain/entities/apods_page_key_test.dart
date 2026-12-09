import 'package:hello_universe/src/domain/entities/apods_page_key.dart';
import 'package:test/test.dart';

import '../../../test_doubles/test_models.dart';

void main() {
  test('is equal when all fields are equal', () {
    expect(TestModels.apodsPageKey(), TestModels.apodsPageKey());
  });

  <String, ApodsPageKey>{
    'startDate': TestModels.apodsPageKey(startDate: DateTime(2001)),
    'endDate': TestModels.apodsPageKey(endDate: DateTime(2001)),
    'isLastPage': TestModels.apodsPageKey(isLastPage: true),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(TestModels.apodsPageKey()));
    });
  });
}
