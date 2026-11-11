import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';
part 'app_notification.g.dart';

/// `NotificationResource` del microservicio Notification
/// (`/notifications/user/:userId`).
///
/// El microservicio envía `status` (`UNREAD`, `READ`, `ARCHIVED`); la fake API
/// envía `read: bool`. [read] acepta ambas formas.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required int id,
    required int userId,
    required String title,
    required String content,
    @JsonKey(readValue: _readFlag) @Default(false) bool read,
    String? createdAt,
    String? readAt,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);
}

Object? _readFlag(Map<dynamic, dynamic> json, String key) {
  final flag = json['read'];
  if (flag is bool) return flag;
  final status = json['status'];
  if (status is String) return status.toUpperCase() != 'UNREAD';
  return null;
}
