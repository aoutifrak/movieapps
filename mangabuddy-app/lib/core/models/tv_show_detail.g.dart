// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_show_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TVShowDetail _$TVShowDetailFromJson(Map<String, dynamic> json) =>
    _TVShowDetail(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      originalName: json['original_name'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      firstAirDate: json['first_air_date'] as String?,
      lastAirDate: json['last_air_date'] as String?,
      numberOfSeasons: (json['number_of_seasons'] as num?)?.toInt() ?? 0,
      numberOfEpisodes: (json['number_of_episodes'] as num?)?.toInt() ?? 0,
      voteAverage: json['vote_average'] as num? ?? 0.0,
      voteCount: (json['vote_count'] as num?)?.toInt() ?? 0,
      overview: json['overview'] as String? ?? '',
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      originalLanguage: json['original_language'] as String?,
      status: json['status'] as String?,
      networks: json['networks'] as List<dynamic>? ?? const [],
    );

Map<String, dynamic> _$TVShowDetailToJson(_TVShowDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'original_name': instance.originalName,
      'poster_path': instance.posterPath,
      'backdrop_path': instance.backdropPath,
      'first_air_date': instance.firstAirDate,
      'last_air_date': instance.lastAirDate,
      'number_of_seasons': instance.numberOfSeasons,
      'number_of_episodes': instance.numberOfEpisodes,
      'vote_average': instance.voteAverage,
      'vote_count': instance.voteCount,
      'overview': instance.overview,
      'genres': instance.genres,
      'original_language': instance.originalLanguage,
      'status': instance.status,
      'networks': instance.networks,
    };
