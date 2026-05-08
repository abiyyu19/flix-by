import 'package:flix_by/app/app.dart';
import 'package:flix_by/domain/domain.dart';

abstract interface class MovieRepository {
  Future<Result<List<Movie>>> getNowPlaying({int page = 1});
  Future<Result<List<Movie>>> getUpcoming({int page = 1});
  Future<Result<Movie>> getDetail({required int id});
  Future<Result<List<Actor>>> getActors({required int id});
}
