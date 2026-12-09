import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:hello_universe/src/data/models/media_type_dto.dart';
import 'package:hello_universe/src/data/serializer.dart';
import 'package:test/test.dart';

void main() {
  final apod = ApodDto(
    (builder) => builder
      ..copyright = '@zx11'
      ..date = '2030-11-11'
      ..explanation = 'awesome image'
      ..mediaType = MediaTypeDto.image
      ..title = 'title-z5'
      ..url = 'xyz.com'
      ..thumbnailUrl = 'xyz.com/thumbnail',
  );
  final serializedApod = {
    'copyright': '@zx11',
    'date': '2030-11-11',
    'explanation': 'awesome image',
    'media_type': 'image',
    'title': 'title-z5',
    'url': 'xyz.com',
    'thumbnail_url': 'xyz.com/thumbnail',
  };

  group('$ApodDto', () {
    test('serializes $ApodDto to a map', () {
      final serialized = serializers.serializeWith(ApodDto.serializer, apod);

      expect(serialized, serializedApod);
    });

    test('deserialized $ApodDto from a map', () {
      final deserialized = serializers.deserializeWith(
        ApodDto.serializer,
        serializedApod,
      );

      expect(deserialized, apod);
    });
  });

  group('$MediaTypeDto', () {
    <MediaTypeDto, String>{
      MediaTypeDto.image: 'image',
      MediaTypeDto.video: 'video',
      MediaTypeDto.webApp: 'web_app',
      MediaTypeDto.other: 'other',
    }.forEach((type, value) {
      test('serializes $type into $value', () {
        final serialized = serializers.serializeWith(
          MediaTypeDto.serializer,
          type,
        );
        expect(serialized, value);
      });

      test('deserialized $value into $type', () {
        final deserialized = serializers.deserializeWith(
          MediaTypeDto.serializer,
          value,
        );
        expect(deserialized, type);
      });
    });
  });
}
