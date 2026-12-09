import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:hello_universe/src/data/models/media_type_dto.dart';
import 'package:test/test.dart';

void main() {
  Map<String, dynamic> json({Object? mediaType = 'image'}) => {
    'date': '2030-11-11',
    'title': 'title-z5',
    'explanation': 'awesome image',
    'credit': 'credit-z5',
    'copyright': '@zx11',
    'media_type': mediaType,
    'url': 'xyz.com',
    'thumbnail_url': 'xyz.com/thumbnail',
    'source_url': 'xyz.com/source',
  };

  test('reads all fields from snake case keys', () {
    final dto = ApodDto.fromJson(json());

    expect(dto.date, '2030-11-11');
    expect(dto.title, 'title-z5');
    expect(dto.explanation, 'awesome image');
    expect(dto.credit, 'credit-z5');
    expect(dto.copyright, '@zx11');
    expect(dto.mediaType, MediaTypeDto.image);
    expect(dto.url, 'xyz.com');
    expect(dto.thumbnailUrl, 'xyz.com/thumbnail');
    expect(dto.sourceUrl, 'xyz.com/source');
  });

  test('reads missing optional fields as null', () {
    final dto = ApodDto.fromJson({
      'date': '2030-11-11',
      'title': 'title-z5',
      'explanation': 'awesome image',
      'media_type': 'video',
    });

    expect(dto.credit, isNull);
    expect(dto.copyright, isNull);
    expect(dto.url, isNull);
    expect(dto.thumbnailUrl, isNull);
    expect(dto.sourceUrl, isNull);
  });

  <String, MediaTypeDto>{
    'image': MediaTypeDto.image,
    'video': MediaTypeDto.video,
    'web_app': MediaTypeDto.webApp,
    'other': MediaTypeDto.other,
    'hologram': MediaTypeDto.other,
  }.forEach((value, type) {
    test('reads media type $value as $type', () {
      expect(ApodDto.fromJson(json(mediaType: value)).mediaType, type);
    });
  });

  test('throws when a required field is missing', () {
    expect(
      () => ApodDto.fromJson(json()..remove('title')),
      throwsA(isA<TypeError>()),
    );
  });
}
