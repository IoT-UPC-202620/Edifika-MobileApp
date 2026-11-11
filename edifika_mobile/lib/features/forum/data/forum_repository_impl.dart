import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/events/data_changes.dart';
import '../../../core/network/api_client.dart';
import '../domain/forum_repository.dart';
import '../domain/post.dart';

class ForumRepositoryImpl implements ForumRepository {
  ForumRepositoryImpl(this._dio, [this._changes]);

  final Dio _dio;
  final DataChanges? _changes;

  /// El microservicio Forum pagina (`Page<PostResource>`, 10 por defecto, más
  /// recientes primero). Se recorren las páginas hasta `last: true`. La fake
  /// API responde `{ content: [...] }` sin `last`: se toma como única página.
  static const int _pageSize = 50;
  static const int _maxPages = 20;

  @override
  Future<List<Post>> getPosts() => guardApiCall(() async {
        final posts = <Post>[];
        for (var page = 0; page < _maxPages; page++) {
          final response = await _dio.get<Object>(
            ApiEndpoints.posts,
            queryParameters: {'page': page, 'size': _pageSize},
          );
          final data = response.data;
          final batch = parseList(data, Post.fromJson);
          posts.addAll(batch);
          final isLast = data is! Map<String, dynamic> || data['last'] != false;
          if (isLast || batch.isEmpty) break;
        }
        return posts;
      });

  @override
  Future<Post> createPost({required int residentId, required String title, required String content}) =>
      guardApiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          ApiEndpoints.posts,
          data: {
            'residentId': residentId,
            'title': title,
            'content': content,
            // json-server no genera la fecha; un microservicio real la ignoraría.
            'createdAt': DateTime.now().toIso8601String(),
          },
        );
        _changes?.notify();
        return Post.fromJson(response.data!);
      });
}
