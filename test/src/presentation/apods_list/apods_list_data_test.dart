import 'package:hello_universe/src/presentation/apods_list/apods_list_data.dart';
import 'package:test/test.dart';

import '../../../test_doubles/test_models.dart';

void main() {
  test('is equal when all fields are equal', () {
    expect(TestModels.apodsData(), TestModels.apodsData());
  });

  <String, ApodsListData>{
    'apodPages': TestModels.apodsData(
      apodPages: [
        [TestModels.apod(title: 'other')],
      ],
    ),
    'apodPageKeys': TestModels.apodsData(
      apodPageKeys: [TestModels.apodsPageKey(isLastPage: true)],
    ),
    'hasNextPage': TestModels.apodsData(hasNextPage: false),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(TestModels.apodsData()));
    });
  });
}
