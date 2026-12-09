library apod;

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:hello_universe/src/data/models/media_type_dto.dart';
import 'package:hello_universe/src/data/serializer.dart';

part 'apod_dto.g.dart';

abstract class ApodDto implements Built<ApodDto, ApodDtoBuilder> {
  factory ApodDto([void Function(ApodDtoBuilder) updates]) = _$ApodDto;

  ApodDto._();

  /// The APOD date in YYYY-MM-DD format.
  String get date;

  String get title;

  String get explanation;

  String? get credit;

  String? get copyright;

  @BuiltValueField(wireName: 'media_type')
  MediaTypeDto get mediaType;

  String? get url;

  @BuiltValueField(wireName: 'thumbnail_url')
  String? get thumbnailUrl;

  @BuiltValueField(wireName: 'source_url')
  String? get sourceUrl;

  static Serializer<ApodDto> get serializer => _$apodDtoSerializer;

  Map<String, dynamic>? toJson() =>
      serializers.serializeWith(ApodDto.serializer, this)
          as Map<String, dynamic>?;

  static ApodDto? fromJson(Map<String, dynamic> json) =>
      serializers.deserializeWith(ApodDto.serializer, json);
}
