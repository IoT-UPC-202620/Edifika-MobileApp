import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/events/data_changes.dart';
import '../../../core/network/api_client.dart';
import '../domain/announcement.dart';
import '../domain/announcements_repository.dart';

class AnnouncementsRepositoryImpl implements AnnouncementsRepository {
  AnnouncementsRepositoryImpl(this._dio, [this._changes]);

  final Dio _dio;
  final DataChanges? _changes;

  @override
  Future<List<Announcement>> getByBuilding(int buildingId) => guardApiCall(() async {
        final response = await _dio.get<Object>(
          ApiEndpoints.announcements,
          queryParameters: {'buildingId': buildingId},
        );
        return parseList(response.data, Announcement.fromJson).where((a) => !a.isArchived).toList();
      });

  /// `GET /announcements/reads?userId=`.
  @override
  Future<List<AnnouncementRead>> getReadsByUser(int userId) => guardApiCall(() async {
        final response = await _dio.get<Object>(
          ApiEndpoints.announcementReads,
          queryParameters: {'userId': userId},
        );
        return parseList(response.data, AnnouncementRead.fromJson);
      });

  /// `POST /announcements/{id}/read` con `{ userId }`.
  @override
  Future<AnnouncementRead> confirmRead({required int announcementId, required int userId}) =>
      guardApiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          '${ApiEndpoints.announcements}/$announcementId/read',
          data: {'userId': userId},
        );
        _changes?.notify();
        return AnnouncementRead.fromJson(response.data!);
      });
}
