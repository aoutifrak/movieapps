// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
SearchResult _$SearchResultFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'movie':
          return SearchResultMovie.fromJson(
            json
          );
                case 'tv':
          return SearchResultTV.fromJson(
            json
          );
                case 'person':
          return SearchResultPerson.fromJson(
            json
          );

          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'SearchResult',
  'Invalid union type "${json['runtimeType']}"!'
);
        }

}

/// @nodoc
mixin _$SearchResult {

 int get id;
/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultCopyWith<SearchResult> get copyWith => _$SearchResultCopyWithImpl<SearchResult>(this as SearchResult, _$identity);

  /// Serializes this SearchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResult&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SearchResult(id: $id)';
}


}

/// @nodoc
abstract mixin class $SearchResultCopyWith<$Res>  {
  factory $SearchResultCopyWith(SearchResult value, $Res Function(SearchResult) _then) = _$SearchResultCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SearchResultCopyWithImpl<$Res>
    implements $SearchResultCopyWith<$Res> {
  _$SearchResultCopyWithImpl(this._self, this._then);

  final SearchResult _self;
  final $Res Function(SearchResult) _then;

/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResult].
extension SearchResultPatterns on SearchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchResultMovie value)?  movie,TResult Function( SearchResultTV value)?  tv,TResult Function( SearchResultPerson value)?  person,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchResultMovie() when movie != null:
return movie(_that);case SearchResultTV() when tv != null:
return tv(_that);case SearchResultPerson() when person != null:
return person(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchResultMovie value)  movie,required TResult Function( SearchResultTV value)  tv,required TResult Function( SearchResultPerson value)  person,}){
final _that = this;
switch (_that) {
case SearchResultMovie():
return movie(_that);case SearchResultTV():
return tv(_that);case SearchResultPerson():
return person(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchResultMovie value)?  movie,TResult? Function( SearchResultTV value)?  tv,TResult? Function( SearchResultPerson value)?  person,}){
final _that = this;
switch (_that) {
case SearchResultMovie() when movie != null:
return movie(_that);case SearchResultTV() when tv != null:
return tv(_that);case SearchResultPerson() when person != null:
return person(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id,  String title, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)?  movie,TResult Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)?  tv,TResult Function( int id,  String name, @JsonKey(name: 'profile_path')  String? profilePath, @JsonKey(name: 'known_for_department')  String? knownForDepartment)?  person,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchResultMovie() when movie != null:
return movie(_that.id,_that.title,_that.posterPath,_that.releaseDate,_that.voteAverage,_that.overview);case SearchResultTV() when tv != null:
return tv(_that.id,_that.name,_that.posterPath,_that.firstAirDate,_that.voteAverage,_that.overview);case SearchResultPerson() when person != null:
return person(_that.id,_that.name,_that.profilePath,_that.knownForDepartment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id,  String title, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)  movie,required TResult Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)  tv,required TResult Function( int id,  String name, @JsonKey(name: 'profile_path')  String? profilePath, @JsonKey(name: 'known_for_department')  String? knownForDepartment)  person,}) {final _that = this;
switch (_that) {
case SearchResultMovie():
return movie(_that.id,_that.title,_that.posterPath,_that.releaseDate,_that.voteAverage,_that.overview);case SearchResultTV():
return tv(_that.id,_that.name,_that.posterPath,_that.firstAirDate,_that.voteAverage,_that.overview);case SearchResultPerson():
return person(_that.id,_that.name,_that.profilePath,_that.knownForDepartment);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id,  String title, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'release_date')  String? releaseDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)?  movie,TResult? Function( int id,  String name, @JsonKey(name: 'poster_path')  String? posterPath, @JsonKey(name: 'first_air_date')  String? firstAirDate, @JsonKey(name: 'vote_average')  double voteAverage,  String? overview)?  tv,TResult? Function( int id,  String name, @JsonKey(name: 'profile_path')  String? profilePath, @JsonKey(name: 'known_for_department')  String? knownForDepartment)?  person,}) {final _that = this;
switch (_that) {
case SearchResultMovie() when movie != null:
return movie(_that.id,_that.title,_that.posterPath,_that.releaseDate,_that.voteAverage,_that.overview);case SearchResultTV() when tv != null:
return tv(_that.id,_that.name,_that.posterPath,_that.firstAirDate,_that.voteAverage,_that.overview);case SearchResultPerson() when person != null:
return person(_that.id,_that.name,_that.profilePath,_that.knownForDepartment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class SearchResultMovie implements SearchResult {
  const SearchResultMovie({required this.id, required this.title, @JsonKey(name: 'poster_path') this.posterPath, @JsonKey(name: 'release_date') this.releaseDate, @JsonKey(name: 'vote_average') this.voteAverage = 0.0, this.overview, final  String? $type}): $type = $type ?? 'movie';
  factory SearchResultMovie.fromJson(Map<String, dynamic> json) => _$SearchResultMovieFromJson(json);

@override final  int id;
 final  String title;
@JsonKey(name: 'poster_path') final  String? posterPath;
@JsonKey(name: 'release_date') final  String? releaseDate;
@JsonKey(name: 'vote_average') final  double voteAverage;
 final  String? overview;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultMovieCopyWith<SearchResultMovie> get copyWith => _$SearchResultMovieCopyWithImpl<SearchResultMovie>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultMovieToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultMovie&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.overview, overview) || other.overview == overview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,posterPath,releaseDate,voteAverage,overview);

@override
String toString() {
  return 'SearchResult.movie(id: $id, title: $title, posterPath: $posterPath, releaseDate: $releaseDate, voteAverage: $voteAverage, overview: $overview)';
}


}

/// @nodoc
abstract mixin class $SearchResultMovieCopyWith<$Res> implements $SearchResultCopyWith<$Res> {
  factory $SearchResultMovieCopyWith(SearchResultMovie value, $Res Function(SearchResultMovie) _then) = _$SearchResultMovieCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'release_date') String? releaseDate,@JsonKey(name: 'vote_average') double voteAverage, String? overview
});




}
/// @nodoc
class _$SearchResultMovieCopyWithImpl<$Res>
    implements $SearchResultMovieCopyWith<$Res> {
  _$SearchResultMovieCopyWithImpl(this._self, this._then);

  final SearchResultMovie _self;
  final $Res Function(SearchResultMovie) _then;

/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? posterPath = freezed,Object? releaseDate = freezed,Object? voteAverage = null,Object? overview = freezed,}) {
  return _then(SearchResultMovie(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SearchResultTV implements SearchResult {
  const SearchResultTV({required this.id, required this.name, @JsonKey(name: 'poster_path') this.posterPath, @JsonKey(name: 'first_air_date') this.firstAirDate, @JsonKey(name: 'vote_average') this.voteAverage = 0.0, this.overview, final  String? $type}): $type = $type ?? 'tv';
  factory SearchResultTV.fromJson(Map<String, dynamic> json) => _$SearchResultTVFromJson(json);

@override final  int id;
 final  String name;
@JsonKey(name: 'poster_path') final  String? posterPath;
@JsonKey(name: 'first_air_date') final  String? firstAirDate;
@JsonKey(name: 'vote_average') final  double voteAverage;
 final  String? overview;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultTVCopyWith<SearchResultTV> get copyWith => _$SearchResultTVCopyWithImpl<SearchResultTV>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultTVToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultTV&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.posterPath, posterPath) || other.posterPath == posterPath)&&(identical(other.firstAirDate, firstAirDate) || other.firstAirDate == firstAirDate)&&(identical(other.voteAverage, voteAverage) || other.voteAverage == voteAverage)&&(identical(other.overview, overview) || other.overview == overview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,posterPath,firstAirDate,voteAverage,overview);

@override
String toString() {
  return 'SearchResult.tv(id: $id, name: $name, posterPath: $posterPath, firstAirDate: $firstAirDate, voteAverage: $voteAverage, overview: $overview)';
}


}

/// @nodoc
abstract mixin class $SearchResultTVCopyWith<$Res> implements $SearchResultCopyWith<$Res> {
  factory $SearchResultTVCopyWith(SearchResultTV value, $Res Function(SearchResultTV) _then) = _$SearchResultTVCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'poster_path') String? posterPath,@JsonKey(name: 'first_air_date') String? firstAirDate,@JsonKey(name: 'vote_average') double voteAverage, String? overview
});




}
/// @nodoc
class _$SearchResultTVCopyWithImpl<$Res>
    implements $SearchResultTVCopyWith<$Res> {
  _$SearchResultTVCopyWithImpl(this._self, this._then);

  final SearchResultTV _self;
  final $Res Function(SearchResultTV) _then;

/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? posterPath = freezed,Object? firstAirDate = freezed,Object? voteAverage = null,Object? overview = freezed,}) {
  return _then(SearchResultTV(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,posterPath: freezed == posterPath ? _self.posterPath : posterPath // ignore: cast_nullable_to_non_nullable
as String?,firstAirDate: freezed == firstAirDate ? _self.firstAirDate : firstAirDate // ignore: cast_nullable_to_non_nullable
as String?,voteAverage: null == voteAverage ? _self.voteAverage : voteAverage // ignore: cast_nullable_to_non_nullable
as double,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SearchResultPerson implements SearchResult {
  const SearchResultPerson({required this.id, required this.name, @JsonKey(name: 'profile_path') this.profilePath, @JsonKey(name: 'known_for_department') this.knownForDepartment, final  String? $type}): $type = $type ?? 'person';
  factory SearchResultPerson.fromJson(Map<String, dynamic> json) => _$SearchResultPersonFromJson(json);

@override final  int id;
 final  String name;
@JsonKey(name: 'profile_path') final  String? profilePath;
@JsonKey(name: 'known_for_department') final  String? knownForDepartment;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultPersonCopyWith<SearchResultPerson> get copyWith => _$SearchResultPersonCopyWithImpl<SearchResultPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultPersonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath)&&(identical(other.knownForDepartment, knownForDepartment) || other.knownForDepartment == knownForDepartment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,profilePath,knownForDepartment);

@override
String toString() {
  return 'SearchResult.person(id: $id, name: $name, profilePath: $profilePath, knownForDepartment: $knownForDepartment)';
}


}

/// @nodoc
abstract mixin class $SearchResultPersonCopyWith<$Res> implements $SearchResultCopyWith<$Res> {
  factory $SearchResultPersonCopyWith(SearchResultPerson value, $Res Function(SearchResultPerson) _then) = _$SearchResultPersonCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'profile_path') String? profilePath,@JsonKey(name: 'known_for_department') String? knownForDepartment
});




}
/// @nodoc
class _$SearchResultPersonCopyWithImpl<$Res>
    implements $SearchResultPersonCopyWith<$Res> {
  _$SearchResultPersonCopyWithImpl(this._self, this._then);

  final SearchResultPerson _self;
  final $Res Function(SearchResultPerson) _then;

/// Create a copy of SearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? profilePath = freezed,Object? knownForDepartment = freezed,}) {
  return _then(SearchResultPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,knownForDepartment: freezed == knownForDepartment ? _self.knownForDepartment : knownForDepartment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
