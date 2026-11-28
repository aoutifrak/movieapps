// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_show.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TVShow {

 int get id; String get name;@JsonKey(name: 'poster_path') String? get posterPath;@JsonKey(name: 'backdrop_path') String? get backdropPath;@JsonKey(name: 'first_air_date') String? get firstAirDate;@JsonKey(name: 'vote_average') num get voteAverage; String? get overview;@JsonKey(name: 'genre_ids') List<int> get genreIds;
/// Create a copy of TVShow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TVShowCopyWith<TVShow> get copyWith => _$TVShowCopyWithImpl<TVShow>(this as TVShow, _$identity);

  /// Serializes this TVShow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TVShow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.overview, overview) || other.overview == overview)&&const DeepCollectionEquality().equals(other.genreIds, genreIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,posterPath,backdropPath,firstAirDate,voteAverage,overview,const DeepCollectionEquality().hash(genreIds));

@override
String toString() {
  return 'TVShow(id: $id, name: $name, posterPath: $posterPath, backdropPath: $backdropPath, firstAirDate: $firstAirDate, voteAverage: $voteAverage, overview: $overview, genreIds: $genreIds)';
}


}

/// @nodoc
abstract mixin class $TVShowCopyWith<$Res>  {
  factory $TVShowCopyWith(TVShow value, $Res Function(TVShow) _then) = _$TVShowCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'first_air_date') String? firstAirDate,@JsonKey(name: 'vote_average') num voteAverage, String? overview,@JsonKey(name: 'genre_ids') List<int> genreIds
});




}
/// @nodoc
class _$TVShowCopyWithImpl<$Res>
    implements $TVShowCopyWith<$Res> {
  _$TVShowCopyWithImpl(this._self, this._then);

  final TVShow _self;
  final $Res Function(TVShow) _then;

/// Create a copy of TVShow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? posterPath = freezed,Object? backdropPath = freezed,Object? firstAirDate = freezed,Object? voteAverage = null,Object? overview = freezed,Object? genreIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as num,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,genreIds: null == genreIds ? _self.genreIds : genreIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [TVShow].
extension TVShowPatterns on TVShow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TVShow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TVShow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TVShow value)  $default,){
final _that = this;
switch (_that) {
case _TVShow():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TVShow value)?  $default,){
final _that = this;
switch (_that) {
case _TVShow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  num voteAverage,  String? overview, @JsonKey(name: 'genre_ids')  List<int> genreIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TVShow() when $default != null:
return $default(_that.id,_that.name,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.voteAverage,_that.overview,_that.genreIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  num voteAverage,  String? overview, @JsonKey(name: 'genre_ids')  List<int> genreIds)  $default,) {final _that = this;
switch (_that) {
case _TVShow():
return $default(_that.id,_that.name,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.voteAverage,_that.overview,_that.genreIds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  num voteAverage,  String? overview, @JsonKey(name: 'genre_ids')  List<int> genreIds)?  $default,) {final _that = this;
switch (_that) {
case _TVShow() when $default != null:
return $default(_that.id,_that.name,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.voteAverage,_that.overview,_that.genreIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TVShow implements TVShow {
  const _TVShow({required this.id, required this.name, @JsonKey(name: 'poster_path') this.posterPath, @JsonKey(name: 'backdrop_path') this.backdropPath, @JsonKey(name: 'first_air_date') this.firstAirDate, @JsonKey(name: 'vote_average') this.voteAverage = 0.0, this.overview, @JsonKey(name: 'genre_ids') final  List<int> genreIds = const []}): _genreIds = genreIds;
  factory _TVShow.fromJson(Map<String, dynamic> json) => _$TVShowFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(name: 'poster_path') final  String? posterPath;
@override@JsonKey(name: 'backdrop_path') final  String? backdropPath;
@override@JsonKey(name: 'first_air_date') final  String? firstAirDate;
@override@JsonKey(name: 'vote_average') final  num voteAverage;
@override final  String? overview;
 final  List<int> _genreIds;
@override@JsonKey(name: 'genre_ids') List<int> get genreIds {
  if (_genreIds is EqualUnmodifiableListView) return _genreIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genreIds);
}


/// Create a copy of TVShow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TVShowCopyWith<_TVShow> get copyWith => __$TVShowCopyWithImpl<_TVShow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TVShowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TVShow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.overview, overview) || other.overview == overview)&&const DeepCollectionEquality().equals(other._genreIds, _genreIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,posterPath,backdropPath,firstAirDate,voteAverage,overview,const DeepCollectionEquality().hash(_genreIds));

@override
String toString() {
  return 'TVShow(id: $id, name: $name, posterPath: $posterPath, backdropPath: $backdropPath, firstAirDate: $firstAirDate, voteAverage: $voteAverage, overview: $overview, genreIds: $genreIds)';
}


}

/// @nodoc
abstract mixin class _$TVShowCopyWith<$Res> implements $TVShowCopyWith<$Res> {
  factory _$TVShowCopyWith(_TVShow value, $Res Function(_TVShow) _then) = __$TVShowCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'first_air_date') String? firstAirDate,@JsonKey(name: 'vote_average') num voteAverage, String? overview,@JsonKey(name: 'genre_ids') List<int> genreIds
});




}
/// @nodoc
class __$TVShowCopyWithImpl<$Res>
    implements _$TVShowCopyWith<$Res> {
  __$TVShowCopyWithImpl(this._self, this._then);

  final _TVShow _self;
  final $Res Function(_TVShow) _then;

/// Create a copy of TVShow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? posterPath = freezed,Object? backdropPath = freezed,Object? firstAirDate = freezed,Object? voteAverage = null,Object? overview = freezed,Object? genreIds = null,}) {
  return _then(_TVShow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as num,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,genreIds: null == genreIds ? _self._genreIds : genreIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
