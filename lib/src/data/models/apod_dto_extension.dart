import 'package:hello_universe/src/data/models/apod_dto.dart';
import 'package:hello_universe/src/data/models/media_type_dto_extension.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' show parseFragment;

extension ApodDtoExtension on ApodDto {
  Apod toEntity() => Apod(
    date: DateTime.parse(date),
    title: title,
    explanation: _plainText(explanation) ?? '',
    credit: _plainText(credit),
    copyright: _plainText(copyright),
    mediaType: mediaType.toEntity(),
    url: url,
    thumbnailUrl: thumbnailUrl,
    sourceUrl: sourceUrl,
  );
}

String? _plainText(String? fragment) {
  if (fragment == null) {
    return null;
  }

  final document = parseFragment(fragment);
  for (final element in document.querySelectorAll('script, style')) {
    element.remove();
  }
  for (final element in document.querySelectorAll('p, div, li, blockquote')) {
    element.append(dom.Text('\n'));
  }
  for (final element in document.querySelectorAll('br')) {
    element.replaceWith(dom.Text('\n'));
  }
  final text = document.text?.trim();
  return text == null || text.isEmpty ? null : text;
}
