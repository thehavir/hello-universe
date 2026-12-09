import 'package:hello_universe/src/data/models/media_type_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'apod_dto.g.dart';

@JsonSerializable(createToJson: false, fieldRename: .snake)
class ApodDto {
  const ApodDto({
    required this.date,
    required this.title,
    required this.explanation,
    required this.mediaType,
    this.credit,
    this.copyright,
    this.url,
    this.thumbnailUrl,
    this.sourceUrl,
  });

  factory ApodDto.fromJson(Map<String, dynamic> json) =>
      _$ApodDtoFromJson(json);

  /// The APOD date in YYYY-MM-DD format.
  final String date;

  final String title;

  final String explanation;

  final String? credit;

  final String? copyright;

  @JsonKey(unknownEnumValue: MediaTypeDto.other)
  final MediaTypeDto mediaType;

  final String? url;

  final String? thumbnailUrl;

  final String? sourceUrl;
}
