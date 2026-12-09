import 'dart:async';

import 'package:chopper/chopper.dart';

typedef JsonFactory = Object Function(Map<String, dynamic> json);

/// Decodes JSON response bodies into classes made with json_serializable.
///
/// Every response type needs an entry in [_factories], keyed by its type.
/// A list response uses the entry of its item type.
class JsonSerializableConverter extends JsonConverter {
  const JsonSerializableConverter(this._factories);

  final Map<Type, JsonFactory> _factories;

  @override
  Future<Response<BodyType>> convertResponse<BodyType, InnerType>(
    Response response,
  ) async {
    final decoded = await super.convertResponse<dynamic, dynamic>(response);

    return decoded.copyWith<BodyType>(
      body: _decode<InnerType>(decoded.body) as BodyType?,
    );
  }

  Object? _decode<T>(Object? json) => switch (json) {
    List() => json.map(_fromJson<T>).toList(),
    _ => _fromJson<T>(json),
  };

  T _fromJson<T>(Object? json) {
    final fromJson = _factories[T];
    if (fromJson == null) {
      throw ArgumentError.value(T, 'T', 'No JSON factory for this type');
    }

    if (json is! Map<String, dynamic>) {
      throw FormatException('Expected a JSON object for $T', json);
    }

    return fromJson(json) as T;
  }
}
