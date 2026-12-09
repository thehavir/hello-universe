// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apod.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Apod {

 DateTime get date; String get title; String get explanation; MediaType get mediaType; String? get url; String? get thumbnailUrl; String? get copyright; String? get credit; String? get sourceUrl;
/// Create a copy of Apod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApodCopyWith<Apod> get copyWith => _$ApodCopyWithImpl<Apod>(this as Apod, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Apod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Apod&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.copyright, _this.copyright) || other.copyright == _this.copyright)&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl));
}


@override
int get hashCode {
  final _this = this as Apod;
  return Object.hash(runtimeType,_this.date,_this.title,_this.explanation,_this.mediaType,_this.url,_this.thumbnailUrl,_this.copyright,_this.credit,_this.sourceUrl);
}

@override
String toString() {
  final _this = this as Apod;
  return 'Apod(date: ${_this.date}, title: ${_this.title}, explanation: ${_this.explanation}, mediaType: ${_this.mediaType}, url: ${_this.url}, thumbnailUrl: ${_this.thumbnailUrl}, copyright: ${_this.copyright}, credit: ${_this.credit}, sourceUrl: ${_this.sourceUrl})';
}


}

/// @nodoc
abstract mixin class $ApodCopyWith<$Res>  {
  factory $ApodCopyWith(Apod value, $Res Function(Apod) _then) = _$ApodCopyWithImpl;
@useResult
$Res call({
 DateTime date, String title, String explanation, MediaType mediaType, String? url, String? thumbnailUrl, String? copyright, String? credit, String? sourceUrl
});




}
/// @nodoc
class _$ApodCopyWithImpl<$Res>
    implements $ApodCopyWith<$Res> {
  _$ApodCopyWithImpl(this._self, this._then);

  final Apod _self;
  final $Res Function(Apod) _then;

/// Create a copy of Apod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? title = null,Object? explanation = null,Object? mediaType = null,Object? url = freezed,Object? thumbnailUrl = freezed,Object? copyright = freezed,Object? credit = freezed,Object? sourceUrl = freezed,}) {
  return _then(Apod(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,copyright: freezed == copyright ? _self.copyright : copyright // ignore: cast_nullable_to_non_nullable
as String?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Apod].
extension ApodPatterns on Apod {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Apod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Apod() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Apod value)  $default,){
final _that = this;
switch (_that) {
case _Apod():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Apod value)?  $default,){
final _that = this;
switch (_that) {
case _Apod() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  String title,  String explanation,  MediaType mediaType,  String? url,  String? thumbnailUrl,  String? copyright,  String? credit,  String? sourceUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Apod() when $default != null:
return $default(_that.date,_that.title,_that.explanation,_that.mediaType,_that.url,_that.thumbnailUrl,_that.copyright,_that.credit,_that.sourceUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  String title,  String explanation,  MediaType mediaType,  String? url,  String? thumbnailUrl,  String? copyright,  String? credit,  String? sourceUrl)  $default,) {final _that = this;
switch (_that) {
case _Apod():
return $default(_that.date,_that.title,_that.explanation,_that.mediaType,_that.url,_that.thumbnailUrl,_that.copyright,_that.credit,_that.sourceUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  String title,  String explanation,  MediaType mediaType,  String? url,  String? thumbnailUrl,  String? copyright,  String? credit,  String? sourceUrl)?  $default,) {final _that = this;
switch (_that) {
case _Apod() when $default != null:
return $default(_that.date,_that.title,_that.explanation,_that.mediaType,_that.url,_that.thumbnailUrl,_that.copyright,_that.credit,_that.sourceUrl);case _:
  return null;

}
}

}

/// @nodoc


class _Apod implements Apod {
  const _Apod({required this.date, required this.title, required this.explanation, required this.mediaType, required this.url, required this.thumbnailUrl, required this.copyright, this.credit, this.sourceUrl});
  

@override final  DateTime date;
@override final  String title;
@override final  String explanation;
@override final  MediaType mediaType;
@override final  String? url;
@override final  String? thumbnailUrl;
@override final  String? copyright;
@override final  String? credit;
@override final  String? sourceUrl;

/// Create a copy of Apod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApodCopyWith<_Apod> get copyWith => __$ApodCopyWithImpl<_Apod>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Apod&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.url, url) || other.url == url)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.copyright, copyright) || other.copyright == copyright)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,title,explanation,mediaType,url,thumbnailUrl,copyright,credit,sourceUrl);
}

@override
String toString() {
    return 'Apod(date: $date, title: $title, explanation: $explanation, mediaType: $mediaType, url: $url, thumbnailUrl: $thumbnailUrl, copyright: $copyright, credit: $credit, sourceUrl: $sourceUrl)';
}


}

/// @nodoc
abstract mixin class _$ApodCopyWith<$Res> implements $ApodCopyWith<$Res> {
  factory _$ApodCopyWith(_Apod value, $Res Function(_Apod) _then) = __$ApodCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, String title, String explanation, MediaType mediaType, String? url, String? thumbnailUrl, String? copyright, String? credit, String? sourceUrl
});




}
/// @nodoc
class __$ApodCopyWithImpl<$Res>
    implements _$ApodCopyWith<$Res> {
  __$ApodCopyWithImpl(this._self, this._then);

  final _Apod _self;
  final $Res Function(_Apod) _then;

/// Create a copy of Apod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? title = null,Object? explanation = null,Object? mediaType = null,Object? url = freezed,Object? thumbnailUrl = freezed,Object? copyright = freezed,Object? credit = freezed,Object? sourceUrl = freezed,}) {
  return _then(_Apod(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as MediaType,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,copyright: freezed == copyright ? _self.copyright : copyright // ignore: cast_nullable_to_non_nullable
as String?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
