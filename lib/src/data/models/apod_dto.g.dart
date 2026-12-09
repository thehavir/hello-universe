// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apod_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<ApodDto> _$apodDtoSerializer = _$ApodDtoSerializer();

class _$ApodDtoSerializer implements StructuredSerializer<ApodDto> {
  @override
  final Iterable<Type> types = const [ApodDto, _$ApodDto];
  @override
  final String wireName = 'ApodDto';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    ApodDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'date',
      serializers.serialize(object.date, specifiedType: const FullType(String)),
      'title',
      serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      ),
      'explanation',
      serializers.serialize(
        object.explanation,
        specifiedType: const FullType(String),
      ),
      'media_type',
      serializers.serialize(
        object.mediaType,
        specifiedType: const FullType(MediaTypeDto),
      ),
    ];
    Object? value;
    value = object.credit;
    if (value != null) {
      result
        ..add('credit')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.copyright;
    if (value != null) {
      result
        ..add('copyright')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.url;
    if (value != null) {
      result
        ..add('url')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.thumbnailUrl;
    if (value != null) {
      result
        ..add('thumbnail_url')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.sourceUrl;
    if (value != null) {
      result
        ..add('source_url')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  ApodDto deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApodDtoBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'date':
          result.date =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'title':
          result.title =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'explanation':
          result.explanation =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'credit':
          result.credit = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'copyright':
          result.copyright = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'media_type':
          result.mediaType =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(MediaTypeDto),
                  )!
                  as MediaTypeDto;
          break;
        case 'url':
          result.url = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'thumbnail_url':
          result.thumbnailUrl = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'source_url':
          result.sourceUrl = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$ApodDto extends ApodDto {
  @override
  final String date;
  @override
  final String title;
  @override
  final String explanation;
  @override
  final String? credit;
  @override
  final String? copyright;
  @override
  final MediaTypeDto mediaType;
  @override
  final String? url;
  @override
  final String? thumbnailUrl;
  @override
  final String? sourceUrl;

  factory _$ApodDto([void Function(ApodDtoBuilder)? updates]) =>
      (ApodDtoBuilder()..update(updates))._build();

  _$ApodDto._({
    required this.date,
    required this.title,
    required this.explanation,
    this.credit,
    this.copyright,
    required this.mediaType,
    this.url,
    this.thumbnailUrl,
    this.sourceUrl,
  }) : super._();
  @override
  ApodDto rebuild(void Function(ApodDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ApodDtoBuilder toBuilder() => ApodDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApodDto &&
        date == other.date &&
        title == other.title &&
        explanation == other.explanation &&
        credit == other.credit &&
        copyright == other.copyright &&
        mediaType == other.mediaType &&
        url == other.url &&
        thumbnailUrl == other.thumbnailUrl &&
        sourceUrl == other.sourceUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, explanation.hashCode);
    _$hash = $jc(_$hash, credit.hashCode);
    _$hash = $jc(_$hash, copyright.hashCode);
    _$hash = $jc(_$hash, mediaType.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, thumbnailUrl.hashCode);
    _$hash = $jc(_$hash, sourceUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ApodDto')
          ..add('date', date)
          ..add('title', title)
          ..add('explanation', explanation)
          ..add('credit', credit)
          ..add('copyright', copyright)
          ..add('mediaType', mediaType)
          ..add('url', url)
          ..add('thumbnailUrl', thumbnailUrl)
          ..add('sourceUrl', sourceUrl))
        .toString();
  }
}

class ApodDtoBuilder implements Builder<ApodDto, ApodDtoBuilder> {
  _$ApodDto? _$v;

  String? _date;
  String? get date => _$this._date;
  set date(String? date) => _$this._date = date;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _explanation;
  String? get explanation => _$this._explanation;
  set explanation(String? explanation) => _$this._explanation = explanation;

  String? _credit;
  String? get credit => _$this._credit;
  set credit(String? credit) => _$this._credit = credit;

  String? _copyright;
  String? get copyright => _$this._copyright;
  set copyright(String? copyright) => _$this._copyright = copyright;

  MediaTypeDto? _mediaType;
  MediaTypeDto? get mediaType => _$this._mediaType;
  set mediaType(MediaTypeDto? mediaType) => _$this._mediaType = mediaType;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _thumbnailUrl;
  String? get thumbnailUrl => _$this._thumbnailUrl;
  set thumbnailUrl(String? thumbnailUrl) => _$this._thumbnailUrl = thumbnailUrl;

  String? _sourceUrl;
  String? get sourceUrl => _$this._sourceUrl;
  set sourceUrl(String? sourceUrl) => _$this._sourceUrl = sourceUrl;

  ApodDtoBuilder();

  ApodDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _title = $v.title;
      _explanation = $v.explanation;
      _credit = $v.credit;
      _copyright = $v.copyright;
      _mediaType = $v.mediaType;
      _url = $v.url;
      _thumbnailUrl = $v.thumbnailUrl;
      _sourceUrl = $v.sourceUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApodDto other) {
    _$v = other as _$ApodDto;
  }

  @override
  void update(void Function(ApodDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApodDto build() => _build();

  _$ApodDto _build() {
    final _$result =
        _$v ??
        _$ApodDto._(
          date: BuiltValueNullFieldError.checkNotNull(date, r'ApodDto', 'date'),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'ApodDto',
            'title',
          ),
          explanation: BuiltValueNullFieldError.checkNotNull(
            explanation,
            r'ApodDto',
            'explanation',
          ),
          credit: credit,
          copyright: copyright,
          mediaType: BuiltValueNullFieldError.checkNotNull(
            mediaType,
            r'ApodDto',
            'mediaType',
          ),
          url: url,
          thumbnailUrl: thumbnailUrl,
          sourceUrl: sourceUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
