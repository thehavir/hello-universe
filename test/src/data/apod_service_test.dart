import 'package:chopper/chopper.dart';
import 'package:hello_universe/src/data/apod_service.dart';
import 'package:hello_universe/src/data/apods_repository_impl.dart';
import 'package:hello_universe/src/data/json_serializable_converter.dart';
import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:hello_universe/src/domain/entities/media_type.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  ApodService createService(MockClientHandler handle) {
    final client = ChopperClient(
      baseUrl: Uri.parse('https://api.example.test'),
      client: MockClient(handle),
      converter: const JsonSerializableConverter({ApodDto: ApodDto.fromJson}),
    );
    addTearDown(client.dispose);
    return ApodServiceProviderImpl(chopperClient: client).create();
  }

  test(
    'requests the backend date range and maps both response schemas',
    () async {
      final service = createService((request) async {
        expect(request.method, 'GET');
        expect(request.url.host, 'api.example.test');
        expect(request.url.path, '/apods');
        expect(request.url.queryParameters, {
          'start_date': '2024-01-15',
          'end_date': '2024-01-16',
        });
        return http.Response(
          '''
        [
          {
            "date": "2024-01-15",
            "title": "Star Cluster",
            "explanation": "A view from Webb.",
            "media_type": "image",
            "url": "https://example.test/preview.jpg",
            "service_version": "v1"
          },
          {
            "date": "2024-01-16",
            "title": "Orbit Viewer",
            "explanation": "<p>Orbit &amp; inclination.</p><p>Read <a href='/more'>more</a>.</p>",
            "credit": "<a href='/team'>APOD team</a>",
            "copyright": "<span>&copy; Example</span>",
            "media_type": "web_app",
            "url": "https://example.test/viewer",
            "thumbnail_url": "https://api.example.test/media/preview.webp",
            "source_url": "https://example.test/apod"
          }
        ]
        ''',
          200,
          headers: {'content-type': 'application/json'},
        );
      });
      final repository = ApodsRepositoryImpl(apodService: service);
      final result = await repository
          .fetchApods(
            startDate: DateTime(2024, 1, 15),
            endDate: DateTime(2024, 1, 16),
          )
          .run();

      final items = result.getOrElse((error) => fail(error.toString()));
      expect(items, hasLength(2));
      expect(items.first.date, DateTime(2024, 1, 15));
      expect(items.first.url, 'https://example.test/preview.jpg');
      expect(items.last.mediaType, MediaType.webApp);
      expect(items.last.explanation, 'Orbit & inclination.\nRead more.');
      expect(items.last.credit, 'APOD team');
      expect(items.last.copyright, '© Example');
      expect(items.last.sourceUrl, 'https://example.test/apod');
      expect(
        items.last.thumbnailUrl,
        'https://api.example.test/media/preview.webp',
      );
    },
  );

  test('handles an empty archive range', () async {
    final service = createService(
      (_) async => http.Response(
        '[]',
        200,
        headers: {'content-type': 'application/json'},
      ),
    );

    final result = await service.fetchApods(
      startDate: '2024-01-15',
      endDate: '2024-01-15',
    );
    expect(result, isEmpty);
  });

  test('reports an unsuccessful backend request', () async {
    final service = createService(
      (_) async => http.Response('unavailable', 503),
    );

    await expectLater(
      service.fetchApods(startDate: '2024-01-15', endDate: '2024-01-16'),
      throwsA(isA<ChopperHttpException>()),
    );
  });
}
