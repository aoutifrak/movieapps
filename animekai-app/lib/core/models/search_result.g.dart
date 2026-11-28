// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchResultMovie _$SearchResultMovieFromJson(Map<String, dynamic> json) =>
    SearchResultMovie(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      overview: json['overview'] as String?,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SearchResultMovieToJson(SearchResultMovie instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'poster_path': instance.posterPath,
      'release_date': instance.releaseDate,
      'vote_average': instance.voteAverage,
      'overview': instance.overview,
      'runtimeType': instance.$type,
    };

SearchResultTV _$SearchResultTVFromJson(Map<String, dynamic> json) =>
    SearchResultTV(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      posterPath: json['poster_path'] as String?,
      firstAirDate: json['first_air_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      overview: json['overview'] as String?,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SearchResultTVToJson(SearchResultTV instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'poster_path': instance.posterPath,
      'first_air_date': instance.firstAirDate,
      'vote_average': instance.voteAverage,
      'overview': instance.overview,
      'runtimeType': instance.$type,
    };

SearchResultPerson _$SearchResultPersonFromJson(Map<String, dynamic> json) =>
    SearchResultPerson(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      profilePath: json['profile_path'] as String?,
      knownForDepartment: json['known_for_department'] as String?,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$SearchResultPersonToJson(SearchResultPerson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'profile_path': instance.profilePath,
      'known_for_department': instance.knownForDepartment,
      'runtimeType': instance.$type,
    };
