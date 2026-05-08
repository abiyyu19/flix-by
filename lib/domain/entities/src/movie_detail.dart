import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_detail.freezed.dart';

@freezed
sealed class MovieDetail with _$MovieDetail {
  const factory MovieDetail({
    required int id,
    required String title,
    String? posterPath,
    required String overview,
    String? backdropPath,
    required int runtime,
    required double voteAverage,
    required List<String> genres,
  }) = _MovieDetail;

  factory MovieDetail.fromJSON(Map<String, dynamic> json) => MovieDetail(
    id: json['id'] as int,
    title: json['title'] as String,
    posterPath: json['poster_path'] as String?,
    overview: json['overview'] as String,
    backdropPath: json['backdrop_path'] as String?,
    runtime: json['runtime'] as int,
    voteAverage: (json['vote_average'] as num).toDouble(),
    genres: (json['genres'] as List<String>).map((e) => e).toList(),
  );
}
