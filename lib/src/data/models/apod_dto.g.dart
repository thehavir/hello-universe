// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apod_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApodDto _$ApodDtoFromJson(Map<String, dynamic> json) => ApodDto(
  date: json['date'] as String,
  title: json['title'] as String,
  explanation: json['explanation'] as String,
  mediaType: $enumDecode(
    _$MediaTypeDtoEnumMap,
    json['media_type'],
    unknownValue: MediaTypeDto.other,
  ),
  credit: json['credit'] as String?,
  copyright: json['copyright'] as String?,
  url: json['url'] as String?,
  thumbnailUrl: json['thumbnail_url'] as String?,
  sourceUrl: json['source_url'] as String?,
);

const _$MediaTypeDtoEnumMap = {
  MediaTypeDto.image: 'image',
  MediaTypeDto.video: 'video',
  MediaTypeDto.webApp: 'web_app',
  MediaTypeDto.other: 'other',
};
