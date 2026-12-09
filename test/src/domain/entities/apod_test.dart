import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:hello_universe/src/domain/entities/media_type.dart';
import 'package:test/test.dart';

import '../../../test_doubles/test_models.dart';

void main() {
  test('is equal when all fields are equal', () {
    expect(_apod(), _apod());
  });

  <String, Apod>{
    'date': _apod(date: DateTime(2001)),
    'title': _apod(title: 'other'),
    'explanation': _apod(explanation: 'other'),
    'mediaType': _apod(mediaType: MediaType.video),
    'url': _apod(url: 'other'),
    'thumbnailUrl': _apod(thumbnailUrl: 'other'),
    'copyright': _apod(copyright: 'other'),
    'credit': _apod(credit: 'other'),
    'sourceUrl': _apod(sourceUrl: 'other'),
  }.forEach((field, other) {
    test('is not equal when $field differs', () {
      expect(other, isNot(_apod()));
    });
  });
}

Apod _apod({
  DateTime? date,
  String? title,
  String? explanation,
  MediaType? mediaType,
  String? url,
  String? thumbnailUrl,
  String? copyright,
  String? credit,
  String? sourceUrl,
}) => TestModels.apod(
  date: date,
  title: title,
  explanation: explanation,
  mediaType: mediaType,
  url: url ?? 'url',
  thumbnailUrl: thumbnailUrl ?? 'thumbnail-url',
  copyright: copyright ?? 'copyright',
  credit: credit ?? 'credit',
  sourceUrl: sourceUrl ?? 'source-url',
);
