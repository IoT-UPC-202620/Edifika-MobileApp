import 'package:freezed_annotation/freezed_annotation.dart';

part 'announcement.freezed.dart';
part 'announcement.g.dart';

/// `AnnouncementResource` del microservicio Communications
/// (`GET /announcements?buildingId=`).
///
/// También acepta los nombres snake_case del modelo del frontend web
/// (`id_announcement`, `id_building`, `created_at`).
@freezed
abstract class Announcement with _$Announcement {
  const Announcement._();

  const factory Announcement({
    @JsonKey(readValue: _readId) required int id,
    @JsonKey(readValue: _readBuildingId) required int buildingId,
    required String title,
    @Default('') String description,
    @Default('') String message,
    @Default('') String priority,
    @Default('ACTIVE') String status,
    @JsonKey(readValue: _readCreatedAt) String? createdAt,
  }) = _Announcement;

  factory Announcement.fromJson(Map<String, dynamic> json) => _$AnnouncementFromJson(json);

  bool get isArchived => status.toUpperCase() == 'ARCHIVED';
}

/// `AnnouncementReadResource` (`GET /announcements/reads?userId=`).
@freezed
abstract class AnnouncementRead with _$AnnouncementRead {
  const factory AnnouncementRead({
    required int id,
    required int announcementId,
    required int userId,
    String? readAt,
  }) = _AnnouncementRead;

  factory AnnouncementRead.fromJson(Map<String, dynamic> json) => _$AnnouncementReadFromJson(json);
}

Object? _readId(Map<dynamic, dynamic> json, String key) => json['id'] ?? json['id_announcement'];
Object? _readBuildingId(Map<dynamic, dynamic> json, String key) => json['buildingId'] ?? json['id_building'];
Object? _readCreatedAt(Map<dynamic, dynamic> json, String key) => json['createdAt'] ?? json['created_at'];
