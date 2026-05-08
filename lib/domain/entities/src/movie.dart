import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie.freezed.dart';

@freezed
sealed class Movie with _$Movie {
  const factory Movie({
    required int id,
    required String title,
    String? posterPath,
  }) = _Movie;

  factory Movie.fromJSON(Map<String, dynamic> json) => Movie(
    id: json['id'] as int,
    title: json['title'] as String,
    posterPath: json['poster_path'] as String?,
  );
}
