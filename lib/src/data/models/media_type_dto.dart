import 'package:json_annotation/json_annotation.dart';

enum MediaTypeDto {
  image,
  video,
  @JsonValue('web_app')
  webApp,
  other,
}
