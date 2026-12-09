// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'apod_service.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$ApodService extends ApodService {
  _$ApodService([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = ApodService;

  @override
  Future<BuiltList<ApodDto>> fetchApods({
    required String startDate,
    required String endDate,
  }) async {
    final Uri $url = Uri.parse('/apods');
    final Map<String, dynamic> $params = <String, dynamic>{
      'start_date': startDate,
      'end_date': endDate,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    final Response<BuiltList<ApodDto>> $response = await client
        .send<BuiltList<ApodDto>, ApodDto>($request);
    return $response.bodyOrThrow;
  }
}
