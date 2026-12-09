import 'package:chopper/chopper.dart';
import 'package:hello_universe/src/data/json_serializable_converter.dart';
import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:http/http.dart' as http;
import 'package:test/test.dart';

void main() {
  const tested = JsonSerializableConverter({ApodDto: ApodDto.fromJson});
  const apodJson =
      '{"date": "2024-01-15", "title": "Star", '
      '"explanation": "Webb", "media_type": "image"}';

  Response<String> response(String body) => Response(
    http.Response(body, 200, headers: {'content-type': 'application/json'}),
    body,
  );

  test('decodes a JSON list into a list of the item type', () async {
    final result = await tested.convertResponse<List<ApodDto>, ApodDto>(
      response('[$apodJson, $apodJson]'),
    );

    expect(result.body, hasLength(2));
    expect(result.body!.first.title, 'Star');
  });

  test('decodes a JSON object into the type', () async {
    final result = await tested.convertResponse<ApodDto, ApodDto>(
      response(apodJson),
    );

    expect(result.body!.title, 'Star');
  });

  <String, String>{'a list item': '[1]', 'the body': '"text"'}.forEach((
    part,
    body,
  ) {
    test('throws $FormatException when $part is not a JSON object', () async {
      await expectLater(
        tested.convertResponse<List<ApodDto>, ApodDto>(response(body)),
        throwsFormatException,
      );
    });
  });

  test('throws for a type without a JSON factory', () async {
    const tested = JsonSerializableConverter({});

    await expectLater(
      tested.convertResponse<ApodDto, ApodDto>(response(apodJson)),
      throwsArgumentError,
    );
  });
}
