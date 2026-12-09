import 'package:hello_universe/src/domain/entities/apod_page.dart';
import 'package:test/test.dart';

import '../../../test_doubles/test_models.dart';

void main() {
  test('is equal when all fields are equal', () {
    expect(_apodPage(), _apodPage());
  });

  <String, ApodPage>{
    'apods': TestModels.apodPage(apods: [TestModels.apod(title: 'other')]),
    'pageKey': TestModels.apodPage(
      apods: [TestModels.apod()],
      pageKey: TestModels.apodsPageKey(isLastPage: true),
    ),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(_apodPage()));
    });
  });
}

ApodPage _apodPage() => TestModels.apodPage(apods: [TestModels.apod()]);
