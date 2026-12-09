import 'package:equatable/equatable.dart';
import 'package:hello_universe/src/domain/entities/media_type.dart';

final class Apod extends Equatable {
  const Apod({
    required this.date,
    required this.title,
    required this.explanation,
    required this.mediaType,
    required this.url,
    required this.thumbnailUrl,
    required this.copyright,
    this.credit,
    this.sourceUrl,
  });

  final DateTime date;
  final String title;
  final String explanation;
  final MediaType mediaType;
  final String? url;
  final String? thumbnailUrl;
  final String? copyright;
  final String? credit;
  final String? sourceUrl;

  @override
  List<Object?> get props => [
    date,
    title,
    explanation,
    mediaType,
    url,
    thumbnailUrl,
    copyright,
    credit,
    sourceUrl,
  ];
}
