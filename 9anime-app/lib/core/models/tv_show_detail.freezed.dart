// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_show_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TVShowDetail {

 int get id; String get name;@JsonKey(name: 'original_name') String? get originalName;@JsonKey(name: 'poster_path') String? get posterPath;@JsonKey(name: 'backdrop_path') String? get backdropPath;@JsonKey(name: 'first_air_date') String? get firstAirDate;@JsonKey(name: 'last_air_date') String? get lastAirDate;@JsonKey(name: 'number_of_seasons') int get numberOfSeasons;@JsonKey(name: 'number_of_episodes') int get numberOfEpisodes;@JsonKey(name: 'vote_average') num get voteAverage;@JsonKey(name: 'vote_count') int get voteCount; String get overview; List<Genre> get genres;@JsonKey(name: 'original_language') String? get originalLanguage; String? get status; List<dynamic> get networks;
/// Create a copy of TVShowDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TVShowDetailCopyWith<TVShowDetail> get copyWith => _$TVShowDetailCopyWithImpl<TVShowDetail>(this as TVShowDetail, _$identity);

  /// Serializes this TVShowDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TVShowDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.lastAirDate, lastAirDate) || other.lastAirDate == lastAirDate)&&(identical(other.numberOfSeasons, numberOfSeasons) || other.numberOfSeasons == numberOfSeasons)&&(identical(other.numberOfEpisodes, numberOfEpisodes) || other.numberOfEpisodes == numberOfEpisodes)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.overview, overview) || other.overview == overview)&&const DeepCollectionEquality().equals(other.genres, genres)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.networks, networks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,originalName,posterPath,backdropPath,firstAirDate,lastAirDate,numberOfSeasons,numberOfEpisodes,voteAverage,voteCount,overview,const DeepCollectionEquality().hash(genres),originalLanguage,status,const DeepCollectionEquality().hash(networks));

@override
String toString() {
  return 'TVShowDetail(id: $id, name: $name, originalName: $originalName, posterPath: $posterPath, backdropPath: $backdropPath, firstAirDate: $firstAirDate, lastAirDate: $lastAirDate, numberOfSeasons: $numberOfSeasons, numberOfEpisodes: $numberOfEpisodes, voteAverage: $voteAverage, voteCount: $voteCount, overview: $overview, genres: $genres, originalLanguage: $originalLanguage, status: $status, networks: $networks)';
}


}

/// @nodoc
abstract mixin class $TVShowDetailCopyWith<$Res>  {
  factory $TVShowDetailCopyWith(TVShowDetail value, $Res Function(TVShowDetail) _then) = _$TVShowDetailCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'original_name') String? originalName,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'first_air_date') String? firstAirDate,@JsonKey(name: 'last_air_date') String? lastAirDate,@JsonKey(name: 'number_of_seasons') int numberOfSeasons,@JsonKey(name: 'number_of_episodes') int numberOfEpisodes,@JsonKey(name: 'vote_average') num voteAverage,@JsonKey(name: 'vote_count') int voteCount, String overview, List<Genre> genres,@JsonKey(name: 'original_language') String? originalLanguage, String? status, List<dynamic> networks
});




}
/// @nodoc
class _$TVShowDetailCopyWithImpl<$Res>
    implements $TVShowDetailCopyWith<$Res> {
  _$TVShowDetailCopyWithImpl(this._self, this._then);

  final TVShowDetail _self;
  final $Res Function(TVShowDetail) _then;

/// Create a copy of TVShowDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? originalName = freezed,Object? posterPath = freezed,Object? backdropPath = freezed,Object? firstAirDate = freezed,Object? lastAirDate = freezed,Object? numberOfSeasons = null,Object? numberOfEpisodes = null,Object? voteAverage = null,Object? voteCount = null,Object? overview = null,Object? genres = null,Object? originalLanguage = freezed,Object? status = freezed,Object? networks = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,lastAirDate: freezed == lastAirDate ? _self.lastAirDate : lastAirDate // ignore: cast_nullable_to_non_nullable
as String?,numberOfSeasons: null == numberOfSeasons ? _self.numberOfSeasons : numberOfSeasons // ignore: cast_nullable_to_non_nullable
as int,numberOfEpisodes: null == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as num,voteCount: null == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int,overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<Genre>,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,networks: null == networks ? _self.networks : networks // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [TVShowDetail].
extension TVShowDetailPatterns on TVShowDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TVShowDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TVShowDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TVShowDetail value)  $default,){
final _that = this;
switch (_that) {
case _TVShowDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TVShowDetail value)?  $default,){
final _that = this;
switch (_that) {
case _TVShowDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'original_name')  String? originalName, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'last_air_date')  String? lastAirDate, @JsonKey(name: 'number_of_seasons')  int numberOfSeasons, @JsonKey(name: 'number_of_episodes')  int numberOfEpisodes, @JsonKey(name: 'vote_average')  num voteAverage, @JsonKey(name: 'vote_count')  int voteCount,  String overview,  List<Genre> genres, @JsonKey(name: 'original_language')  String? originalLanguage,  String? status,  List<dynamic> networks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TVShowDetail() when $default != null:
return $default(_that.id,_that.name,_that.originalName,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.lastAirDate,_that.numberOfSeasons,_that.numberOfEpisodes,_that.voteAverage,_that.voteCount,_that.overview,_that.genres,_that.originalLanguage,_that.status,_that.networks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'original_name')  String? originalName, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'last_air_date')  String? lastAirDate, @JsonKey(name: 'number_of_seasons')  int numberOfSeasons, @JsonKey(name: 'number_of_episodes')  int numberOfEpisodes, @JsonKey(name: 'vote_average')  num voteAverage, @JsonKey(name: 'vote_count')  int voteCount,  String overview,  List<Genre> genres, @JsonKey(name: 'original_language')  String? originalLanguage,  String? status,  List<dynamic> networks)  $default,) {final _that = this;
switch (_that) {
case _TVShowDetail():
return $default(_that.id,_that.name,_that.originalName,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.lastAirDate,_that.numberOfSeasons,_that.numberOfEpisodes,_that.voteAverage,_that.voteCount,_that.overview,_that.genres,_that.originalLanguage,_that.status,_that.networks);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'original_name')  String? originalName, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'backdrop_path')  String? backdropPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'last_air_date')  String? lastAirDate, @JsonKey(name: 'number_of_seasons')  int numberOfSeasons, @JsonKey(name: 'number_of_episodes')  int numberOfEpisodes, @JsonKey(name: 'vote_average')  num voteAverage, @JsonKey(name: 'vote_count')  int voteCount,  String overview,  List<Genre> genres, @JsonKey(name: 'original_language')  String? originalLanguage,  String? status,  List<dynamic> networks)?  $default,) {final _that = this;
switch (_that) {
case _TVShowDetail() when $default != null:
return $default(_that.id,_that.name,_that.originalName,_that.posterPath,_that.backdropPath,_that.firstAirDate,_that.lastAirDate,_that.numberOfSeasons,_that.numberOfEpisodes,_that.voteAverage,_that.voteCount,_that.overview,_that.genres,_that.originalLanguage,_that.status,_that.networks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TVShowDetail implements TVShowDetail {
  const _TVShowDetail({required this.id, required this.name, @JsonKey(name: 'original_name') this.originalName, @JsonKey(name: 'poster_path') this.posterPath, @JsonKey(name: 'backdrop_path') this.backdropPath, @JsonKey(name: 'first_air_date') this.firstAirDate, @JsonKey(name: 'last_air_date') this.lastAirDate, @JsonKey(name: 'number_of_seasons') this.numberOfSeasons = 0, @JsonKey(name: 'number_of_episodes') this.numberOfEpisodes = 0, @JsonKey(name: 'vote_average') this.voteAverage = 0.0, @JsonKey(name: 'vote_count') this.voteCount = 0, this.overview = '', final  List<Genre> genres = const [], @JsonKey(name: 'original_language') this.originalLanguage, this.status, final  List<dynamic> networks = const []}): _genres = genres,_networks = networks;
  factory _TVShowDetail.fromJson(Map<String, dynamic> json) => _$TVShowDetailFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(name: 'original_name') final  String? originalName;
@override@JsonKey(name: 'poster_path') final  String? posterPath;
@override@JsonKey(name: 'backdrop_path') final  String? backdropPath;
@override@JsonKey(name: 'first_air_date') final  String? firstAirDate;
@override@JsonKey(name: 'last_air_date') final  String? lastAirDate;
@override@JsonKey(name: 'number_of_seasons') final  int numberOfSeasons;
@override@JsonKey(name: 'number_of_episodes') final  int numberOfEpisodes;
@override@JsonKey(name: 'vote_average') final  num voteAverage;
@override@JsonKey(name: 'vote_count') final  int voteCount;
@override@JsonKey() final  String overview;
 final  List<Genre> _genres;
@override@JsonKey() List<Genre> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

@override@JsonKey(name: 'original_language') final  String? originalLanguage;
@override final  String? status;
 final  List<dynamic> _networks;
@override@JsonKey() List<dynamic> get networks {
  if (_networks is EqualUnmodifiableListView) return _networks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_networks);
}


/// Create a copy of TVShowDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TVShowDetailCopyWith<_TVShowDetail> get copyWith => __$TVShowDetailCopyWithImpl<_TVShowDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TVShowDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TVShowDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.backdropPath, backdropPath) || other.backdropPath == backdropPath)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.lastAirDate, lastAirDate) || other.lastAirDate == lastAirDate)&&(identical(other.numberOfSeasons, numberOfSeasons) || other.numberOfSeasons == numberOfSeasons)&&(identical(other.numberOfEpisodes, numberOfEpisodes) || other.numberOfEpisodes == numberOfEpisodes)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.overview, overview) || other.overview == overview)&&const DeepCollectionEquality().equals(other._genres, _genres)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._networks, _networks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,originalName,posterPath,backdropPath,firstAirDate,lastAirDate,numberOfSeasons,numberOfEpisodes,voteAverage,voteCount,overview,const DeepCollectionEquality().hash(_genres),originalLanguage,status,const DeepCollectionEquality().hash(_networks));

@override
String toString() {
  return 'TVShowDetail(id: $id, name: $name, originalName: $originalName, posterPath: $posterPath, backdropPath: $backdropPath, firstAirDate: $firstAirDate, lastAirDate: $lastAirDate, numberOfSeasons: $numberOfSeasons, numberOfEpisodes: $numberOfEpisodes, voteAverage: $voteAverage, voteCount: $voteCount, overview: $overview, genres: $genres, originalLanguage: $originalLanguage, status: $status, networks: $networks)';
}


}

/// @nodoc
abstract mixin class _$TVShowDetailCopyWith<$Res> implements $TVShowDetailCopyWith<$Res> {
  factory _$TVShowDetailCopyWith(_TVShowDetail value, $Res Function(_TVShowDetail) _then) = __$TVShowDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'original_name') String? originalName,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'backdrop_path') String? backdropPath,@JsonKey(name: 'first_air_date') String? firstAirDate,@JsonKey(name: 'last_air_date') String? lastAirDate,@JsonKey(name: 'number_of_seasons') int numberOfSeasons,@JsonKey(name: 'number_of_episodes') int numberOfEpisodes,@JsonKey(name: 'vote_average') num voteAverage,@JsonKey(name: 'vote_count') int voteCount, String overview, List<Genre> genres,@JsonKey(name: 'original_language') String? originalLanguage, String? status, List<dynamic> networks
});




}
/// @nodoc
class __$TVShowDetailCopyWithImpl<$Res>
    implements _$TVShowDetailCopyWith<$Res> {
  __$TVShowDetailCopyWithImpl(this._self, this._then);

  final _TVShowDetail _self;
  final $Res Function(_TVShowDetail) _then;

/// Create a copy of TVShowDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? originalName = freezed,Object? posterPath = freezed,Object? backdropPath = freezed,Object? firstAirDate = freezed,Object? lastAirDate = freezed,Object? numberOfSeasons = null,Object? numberOfEpisodes = null,Object? voteAverage = null,Object? voteCount = null,Object? overview = null,Object? genres = null,Object? originalLanguage = freezed,Object? status = freezed,Object? networks = null,}) {
  return _then(_TVShowDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,backdropPath: freezed == backdropPath ? _self.backdropPath : backdropPath // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,lastAirDate: freezed == lastAirDate ? _self.lastAirDate : lastAirDate // ignore: cast_nullable_to_non_nullable
as String?,numberOfSeasons: null == numberOfSeasons ? _self.numberOfSeasons : numberOfSeasons // ignore: cast_nullable_to_non_nullable
as int,numberOfEpisodes: null == numberOfEpisodes ? _self.numberOfEpisodes : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
as int,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as num,voteCount: null == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int,overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<Genre>,originalLanguage: freezed == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,networks: null == networks ? _self._networks : networks // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
