import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../iot/domain/iot_models.dart';
import '../domain/my_access_models.dart';
import '../domain/my_access_repository.dart';

class MyAccessRepositoryImpl implements MyAccessRepository {
  MyAccessRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<DoorSummary>> getDoors() => guardApiCall(() async {
        final response = await _dio.get<Object>('${ApiEndpoints.myAccess}/doors');
        return parseList(response.data, DoorSummary.fromJson);
      });

  @override
  Future<List<AccessCredential>> getCredentials() => guardApiCall(() async {
        final response = await _dio.get<Object>('${ApiEndpoints.myAccess}/credentials');
        return parseList(response.data, AccessCredential.fromJson);
      });

  @override
  Future<List<AccessAttempt>> getAttempts({int limit = 20}) => guardApiCall(() async {
        final response = await _dio.get<Object>('${ApiEndpoints.myAccess}/attempts', queryParameters: {'limit': limit});
        final attempts = parseList(response.data, AccessAttempt.fromJson)
          ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
        return attempts;
      });
}
